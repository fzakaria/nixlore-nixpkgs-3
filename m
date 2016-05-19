From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Thu, 19 May 2016 20:47:50 +0000
Message-ID: <15174.c220447506@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-220447506
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pavucontrol gives many messages like this:

```
(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:9:37: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:10:37: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:11:31: The style property GtkButton:default-border is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:12:39: The style property GtkButton:default-outside-border is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:13:30: The style property GtkButton:image-spacing is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:14:29: The style property GtkButton:inner-border is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:15:31: The style property GtkWidget:interior-focus is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:16:40: The style property GtkButtonBox:child-internal-pad-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:17:40: The style property GtkButtonBox:child-internal-pad-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:18:36: The style property GtkButtonBox:child-min-height is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:19:35: The style property GtkButtonBox:child-min-width is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:20:36: The style property GtkCheckButton:indicator-size is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:21:38: The style property GtkCheckMenuItem:indicator-size is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:22:32: The style property GtkExpander:expander-size is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:23:35: The style property GtkExpander:expander-spacing is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:26:33: The style property GtkMenu:horizontal-padding is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:27:31: The style property GtkMenu:vertical-padding is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:28:30: The style property GtkNotebook:initial-gap is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:29:30: The style property GtkNotebook:tab-overlap is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:30:27: The style property GtkPaned:handle-size is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:31:47: The style property GtkProgressBar:min-horizontal-bar-height is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:32:44: The style property GtkProgressBar:min-vertical-bar-width is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:33:28: The style property GtkRange:slider-width is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:34:28: The style property GtkRange:stepper-size is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:35:31: The style property GtkRange:stepper-spacing is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:36:29: The style property GtkRange:trough-border is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:37:37: The style property GtkRange:trough-under-steppers is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:38:29: The style property GtkScale:value-spacing is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:41:37: The style property GtkScrollbar:min-slider-length is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:43:48: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:44:31: The style property GtkStatusbar:shadow-type is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:49:33: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:50:30: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:51:31: The style property GtkWidget:interior-focus is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:52:27: The style property GtkWidget:link-color is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:53:35: The style property GtkWidget:visited-link-color is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:94:13: The :insensitive pseudo-class is deprecated. Use :disabled instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:95:13: The :insensitive pseudo-class is deprecated. Use :disabled instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:95:25: The :insensitive pseudo-class is deprecated. Use :disabled instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:100:13: The :insensitive pseudo-class is deprecated. Use :disabled instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:101:21: The '-gtk-image-effect' property has been renamed to '-gtk-icon-effect'

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:105:21: The '-gtk-image-effect' property has been renamed to '-gtk-icon-effect'

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:113:27: The :prelight pseudo-class is deprecated. Use :hover instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:123:30: The :insensitive pseudo-class is deprecated. Use :disabled instead.

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:179:30: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:180:33: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version

(pavucontrol:31712): Gtk-WARNING **: Theme parsing error: gtk-widgets.css:214:19: The :insensitive pseudo-class is deprecated. Use :disabled instead.
```
