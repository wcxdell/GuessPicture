//
//  ViewController.m
//  GuessPicture
//
//  Created by 王长旭 on 15/11/25.
//  Copyright © 2015年 王长旭. All rights reserved.
//

#import "ViewController.h"

@interface ViewController ()
@property (nonatomic,strong) UIButton * coverButton;
@property (nonatomic) BOOL zoomed;
@property (strong, nonatomic) IBOutlet UIButton *imageButton;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view, typically from a nib.
}

- (UIStatusBarStyle)preferredStatusBarStyle{
    return UIStatusBarStyleLightContent;
}
- (IBAction)zoomAction {
    self.zoomed = !self.zoomed;
    UIButton *cover = self.coverButton;
    if (self.zoomed) [self.view bringSubviewToFront:self.imageButton];
    CGAffineTransform transform = CGAffineTransformIdentity;
    if (self.zoomed && self.imageButton.bounds.size.width > 0) {
        CGPoint center = self.imageButton.center;
        CGFloat scale = MIN(self.view.bounds.size.width / self.imageButton.bounds.size.width,
                            self.view.bounds.size.height / self.imageButton.bounds.size.height);
        transform = CGAffineTransformMakeTranslation(CGRectGetMidX(self.view.bounds)-center.x,CGRectGetMidY(self.view.bounds)-center.y);
        transform = CGAffineTransformScale(transform,scale,scale);
    }
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{
        cover.alpha = self.zoomed ? 0.5 : 0;
        self.imageButton.transform = transform;
    } completion:nil];
}

#pragma mark - Getter

-(UIButton *)coverButton{
    if (!_coverButton) {
        _coverButton = [UIButton buttonWithType:UIButtonTypeCustom];
        _coverButton.frame = self.view.bounds;
        _coverButton.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        _coverButton.backgroundColor = [UIColor blackColor];
        _coverButton.alpha = 0.0;
        
        [_coverButton addTarget:self action:@selector(zoomAction) forControlEvents:UIControlEventTouchUpInside];
        
        [self.view addSubview:_coverButton];
    }
    return _coverButton;
}

@end
