From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Fri, 29 Nov 2019 03:46:37 +0000
Message-ID: <74242.c559650266@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-559650266
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes

Round 1

- [x] cinnamon-screensaver: ValueError: Namespace AccountsService not available
- [x] cinnamon-common cinnamon-launcher-wrapped: FileNotFoundError (main.js)
- [x] cinnamon-common: JS ERROR: ImportError: No JS module 'cairoNative' found in search path (possibly https://github.com/linuxmint/Cinnamon/issues/3850#issuecomment-246218892 cairo-gobject mappings missing?)
- [x] cinnamon-common cinnamon-killer-daemon-wrapped: ValueError: Namespace Keybinder not available

Round 2

- [x] cinnamon-screensaver: ValueError: Namespace XApp not available

Round 3
- [ ] cinnamon-screensaver: Settings schema 'org.gnome.libgnomekbd.desktop' is not installed
