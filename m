From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm typing to search broken
Date: Sun, 12 Apr 2020 08:29:58 +0000
Message-ID: <80030.c612581808@nixpkgs.nixlore.dev>
In-Reply-To: <80030@nixpkgs.nixlore.dev>
References: <80030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80030#issuecomment-612581808
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some errors (or rather warnings, maybe unrelated) launching pcmanfm from a terminal.
```
brad@anpan:~/ > pcmanfm

** (pcmanfm:8836): WARNING **: 03:27:43.246: The directory '~/Templates' doesn't exist, ignoring it

(pcmanfm:8836): Gtk-WARNING **: 03:27:43.348: Theme parsing error: <data>:2:27: The style property GtkWidget:focus-padding is deprecated and shouldn't be used anymore. It will be removed in a future version

(pcmanfm:8836): Gtk-WARNING **: 03:27:43.348: Theme parsing error: <data>:3:30: The style property GtkWidget:focus-line-width is deprecated and shouldn't be used anymore. It will be removed in a future version
```
These ones happen specifically if I start typing in the window with plans to search:
```
Gdk-Message: 03:27:53.484: Window 0x11829c0 is a temporary window without parent, application will not be able to position it on screen.
Gdk-Message: 03:27:53.484: Window 0x11829c0 is a temporary window without parent, application will not be able to position it on screen.
Gdk-Message: 03:27:53.484: Window 0x11829c0 is a temporary window without parent, application will not be able to position it on screen.
```
(repeated lines continuing with each keystroke...)
