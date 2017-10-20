From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam no longer works
Date: Fri, 20 Oct 2017 15:12:40 +0000
Message-ID: <30599.c338235422@nixpkgs.nixlore.dev>
In-Reply-To: <30599@nixpkgs.nixlore.dev>
References: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599#issuecomment-338235422
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it enough just to `rm -rf ~/.local/share/Steam`?  I tried that and when I run it, I get a dialog asking if I want to reinstall Steam. When I press reinstall, I get this:

```
andy@xps ~> steam

** (zenity:1942): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(zenity:1942): Gtk-WARNING **: Could not find the icon 'dialog-question-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
Gtk-Message: GtkDialog mapped without a transient parent. This is discouraged.
Setting up Steam content in /home/andy/.local/share/Steam
cp: cannot create regular file '/home/andy/Desktop/steam.desktop': Permission denied
Running Steam on nixos 18.03pre118082.00e56fbbee 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0)
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```
