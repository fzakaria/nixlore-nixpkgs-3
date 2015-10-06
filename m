From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glade doesn't work
Date: Tue, 06 Oct 2015 13:27:48 +0000
Message-ID: <10253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10253
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I install `glade` using `nix-env -i glade`. If I click any button - it freezes and I can kill it using `kill` only.
Log:

```
$ glade
** (glade:3308): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(glade:3308): GLib-GObject-WARNING **: The property GtkWidget:margin-left is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkButton:xalign is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkButton:use-stock is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkSettings:gtk-button-images is deprecated and shouldn't be used anymore. It will be removed in a future version.
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.

(glade:3308): GLib-GObject-WARNING **: The property GtkSettings:gtk-menu-images is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkImage:stock is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkWidget:margin-right is deprecated and shouldn't be used anymore. It will be removed in a future version.
GladeUI-Message: No DevHelp installed on your system, devhelp feature will be disabled.
GladeUI-Message: 20 missing displayable value for GtkWidget::AtkObject::accessible-role
GladeUI-Message: 1 missing displayable value for GtkButtonBox::layout-style
GladeUI-Message: 1 missing displayable value for GtkScrolledWindow::hscrollbar-policy
GladeUI-Message: 4 missing displayable value for GtkAboutDialog::license-type
GladeUI-Message: Glade needs artwork; a default icon will be used for the following classes:
    GtkApplicationWindow    needs an icon named 'widget-gtk-applicationwindow'

(glade:3308): GLib-GObject-WARNING **: cannot register existing type 'GtkOffscreenWindow'

(glade:3308): GLib-CRITICAL **: g_once_init_leave: assertion 'result != 0' failed

(glade:3308): GLib-GObject-WARNING **: The property GtkCellRendererPixbuf:stock-id is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkWidget:double-buffered is deprecated and shouldn't be used anymore. It will be removed in a future version.

(glade:3308): GLib-GObject-WARNING **: The property GtkWindow:has-resize-grip is deprecated and shouldn't be used anymore. It will be removed in a future version.
[1]    3308 terminated  glade
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10253
