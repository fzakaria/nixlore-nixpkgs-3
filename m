From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pantheon-terminal: no window decoration (with XFCE)
Date: Sun, 24 Jul 2016 01:02:33 +0000
Message-ID: <17224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17224
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![bildschirmfoto 2016-07-24 um 02 53 22](https://cloud.githubusercontent.com/assets/91113/17081092/7440c976-514a-11e6-8366-6f2681908f0f.png)
### Steps to reproduce
1. my simple configuration with XFCE on VirtualBox: https://github.com/davidak/nixos-config/blob/29dbbb8f9e48f8351160956ef63469c7f8cfdbd6/default-desktop/configuration.nix
2. `[root@default:/home/davidak]# nix-env -i pantheon-terminal`
3. `[davidak@default:~]$ pantheon-terminal`
```
[davidak@default:~]$ pantheon-terminal 
[_LOG_LEVEL_INFO 02:53:13.552265] Application.vala:153: Terminal version: 0.3.1.3
[_LOG_LEVEL_INFO 02:53:13.552446] Application.vala:155: Kernel version: 4.4.14
[_LOG_LEVEL_INFO 02:53:13.557852] [GLib-GIO] Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[_LOG_LEVEL_DEBUG 02:53:13.558236] Settings.vala:158: Loading settings from schema 'org.pantheon.terminal.saved-state'
[_LOG_LEVEL_DEBUG 02:53:13.558895] Settings.vala:158: Loading settings from schema 'org.pantheon.terminal.settings'
[_LOG_LEVEL_WARN 02:53:13.595524] Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[_LOG_LEVEL_DEBUG 02:53:13.595804] [Gtk] Connecting to session manager
[_LOG_LEVEL_WARN 02:53:13.602009] [Gtk] Theme parsing error: gtk.css:27:10: The 'engine' property is ignored
[_LOG_LEVEL_WARN 02:53:13.603721] [Gtk] Theme parsing error: gtk.css:29:23: Custom CSS properties are no longer supported.
[_LOG_LEVEL_WARN 02:53:13.603837] [Gtk] Theme parsing error: gtk.css:30:22: Custom CSS properties are no longer supported.
[_LOG_LEVEL_WARN 02:53:13.604055] [Gtk] Theme parsing error: gtk.css:46:39: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.604251] [Gtk] Theme parsing error: gtk.css:47:39: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.604350] [Gtk] Theme parsing error: gtk.css:48:39: The style property GtkWidget:interior-focus is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.604516] [Gtk] Theme parsing error: gtk.css:63:13: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.604671] [Gtk] Theme parsing error: gtk.css:94:17: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.604756] [Gtk] Theme parsing error: gtk.css:94:37: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.604914] [Gtk] Theme parsing error: gtk.css:120:36: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605026] [Gtk] Theme parsing error: gtk.css:144:23: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605124] [Gtk] Theme parsing error: gtk.css:161:24: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.605284] [Gtk] Theme parsing error: gtk.css:182:18: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605369] [Gtk] Theme parsing error: gtk.css:182:38: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605476] [Gtk] Theme parsing error: gtk.css:200:19: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.605582] [Gtk] Theme parsing error: gtk.css:200:40: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.605678] [Gtk] Theme parsing error: gtk.css:206:18: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605760] [Gtk] Theme parsing error: gtk.css:206:31: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.605842] [Gtk] Theme parsing error: gtk.css:206:51: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.605923] [Gtk] Theme parsing error: gtk.css:206:64: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.606024] [Gtk] Theme parsing error: gtk.css:220:17: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606128] [Gtk] Theme parsing error: gtk.css:242:30: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606394] [Gtk] Theme parsing error: gtk.css:310:21: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606515] [Gtk] Theme parsing error: gtk.css:336:30: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.606610] [Gtk] Theme parsing error: gtk.css:343:19: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606694] [Gtk] Theme parsing error: gtk.css:343:51: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606838] [Gtk] Theme parsing error: gtk.css:363:28: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.606934] [Gtk] Theme parsing error: gtk.css:363:58: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.609613] [Gtk] Theme parsing error: gtk.css:27:10: The 'engine' property is ignored
[_LOG_LEVEL_WARN 02:53:13.609704] [Gtk] Theme parsing error: gtk.css:29:23: Custom CSS properties are no longer supported.
[_LOG_LEVEL_WARN 02:53:13.609794] [Gtk] Theme parsing error: gtk.css:30:22: Custom CSS properties are no longer supported.
[_LOG_LEVEL_WARN 02:53:13.609976] [Gtk] Theme parsing error: gtk.css:46:39: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.610067] [Gtk] Theme parsing error: gtk.css:47:39: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.610157] [Gtk] Theme parsing error: gtk.css:48:39: The style property GtkWidget:interior-focus is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.610296] [Gtk] Theme parsing error: gtk.css:63:13: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.610426] [Gtk] Theme parsing error: gtk.css:94:17: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.610513] [Gtk] Theme parsing error: gtk.css:94:37: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.610636] [Gtk] Theme parsing error: gtk.css:120:36: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.610745] [Gtk] Theme parsing error: gtk.css:144:23: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.610845] [Gtk] Theme parsing error: gtk.css:161:24: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.610958] [Gtk] Theme parsing error: gtk.css:182:18: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.611045] [Gtk] Theme parsing error: gtk.css:182:38: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.611154] [Gtk] Theme parsing error: gtk.css:200:19: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.611282] [Gtk] Theme parsing error: gtk.css:200:40: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.611378] [Gtk] Theme parsing error: gtk.css:206:18: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.611463] [Gtk] Theme parsing error: gtk.css:206:31: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.611551] [Gtk] Theme parsing error: gtk.css:206:51: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.611636] [Gtk] Theme parsing error: gtk.css:206:64: The :inconsistent pseudo-class is deprecated. Use :indeterminate instead.
[_LOG_LEVEL_WARN 02:53:13.611735] [Gtk] Theme parsing error: gtk.css:220:17: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.611840] [Gtk] Theme parsing error: gtk.css:242:30: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.612029] [Gtk] Theme parsing error: gtk.css:310:21: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.612150] [Gtk] Theme parsing error: gtk.css:336:30: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.612305] [Gtk] Theme parsing error: gtk.css:343:19: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.612408] [Gtk] Theme parsing error: gtk.css:343:51: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.612542] [Gtk] Theme parsing error: gtk.css:363:28: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.612628] [Gtk] Theme parsing error: gtk.css:363:58: The :insensitive pseudo-class is deprecated. Use :disabled instead.
[_LOG_LEVEL_WARN 02:53:13.785616] [Gtk] Theme parsing error: <data>:3:44: The style property GtkButton:default-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.785703] [Gtk] Theme parsing error: <data>:4:52: The style property GtkButton:default-outside-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.785748] [Gtk] Theme parsing error: <data>:5:41: The style property GtkButton:inner-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.785854] [Gtk] Theme parsing error: <data>:6:46: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.786018] [Gtk] Theme parsing error: <data>:7:43: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.813114] [Gtk] Theme parsing error: <data>:3:44: The style property GtkButton:default-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.813205] [Gtk] Theme parsing error: <data>:4:52: The style property GtkButton:default-outside-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.813755] [Gtk] Theme parsing error: <data>:5:41: The style property GtkButton:inner-border is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.813814] [Gtk] Theme parsing error: <data>:6:46: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.813888] [Gtk] Theme parsing error: <data>:7:43: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version
[_LOG_LEVEL_WARN 02:53:13.864508] [Gtk] Allocating size to GtkNotebook 0x1b04420 without calling gtk_widget_get_preferred_width/height(). How does the code know the size to allocate?
[_LOG_LEVEL_FATAL 02:53:13.867750] [Gtk] gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook
[_LOG_LEVEL_FATAL 02:53:13.867820] PantheonTerminal will not function properly.
```
## Technical details
- System: NixOS 16.09pre87354.d217279 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre87354.d217279" (nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17224
