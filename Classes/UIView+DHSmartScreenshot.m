//
//  UIView+DHSmartScreenshot.m
//  TableViewScreenshots
//
//  Created by Hernandez Alvarez, David on 11/30/13.
//  Copyright (c) 2013 David Hernandez. All rights reserved.
//

#import "UIView+DHSmartScreenshot.h"

@implementation UIView (DHSmartScreenshot)

- (UIImage *)screenshot
{
	return [self screenshotForCroppingRect:self.bounds];
}

- (UIImage *)screenshotForCroppingRect:(CGRect)croppingRect
{
    if (@available(iOS 10.0, *)) {
        UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat defaultFormat];
        format.scale = [UIScreen mainScreen].scale;
        format.opaque = NO;
        
        UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:croppingRect.size format:format];
        return [renderer imageWithActions:^(UIGraphicsImageRendererContext * _Nonnull rendererContext) {
            CGContextRef context = rendererContext.CGContext;
            // Move the context’s origin so the desired croppingRect will be at (0,0)
            CGContextTranslateCTM(context, -croppingRect.origin.x, -croppingRect.origin.y);
            [self layoutIfNeeded];
            [self.layer renderInContext:context];
        }];
    } else {
        // Fallback on earlier versions
        UIGraphicsBeginImageContextWithOptions(croppingRect.size, NO, [UIScreen mainScreen].scale);
        CGContextRef context = UIGraphicsGetCurrentContext();
        if (!context) {
            UIGraphicsEndImageContext();
            return nil;
        }
        CGContextTranslateCTM(context, -croppingRect.origin.x, -croppingRect.origin.y);
        [self layoutIfNeeded];
        [self.layer renderInContext:context];
        UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
        UIGraphicsEndImageContext();
        return image;
    }
}

@end
