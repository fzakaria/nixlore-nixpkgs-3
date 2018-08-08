From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-xmpp: create proper runtime environment
Date: Wed, 08 Aug 2018 18:34:06 +0000
Message-ID: <44729.c411507849@nixpkgs.nixlore.dev>
In-Reply-To: <44729@nixpkgs.nixlore.dev>
References: <44729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44729#issuecomment-411507849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44729&attempt_id=34661f87-4724-41c7-b5e2-0924ab6a9191)

Attempted: weechat-xmpp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sw9py481fphszp1kjdxj7azy5y4wkk6h-weechat-jabber-2017-08-30
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sw9py481fphszp1kjdxj7azy5y4wkk6h-weechat-jabber-2017-08-30
checking for references to /build in /nix/store/sw9py481fphszp1kjdxj7azy5y4wkk6h-weechat-jabber-2017-08-30...
/nix/store/sw9py481fphszp1kjdxj7azy5y4wkk6h-weechat-jabber-2017-08-30
```
