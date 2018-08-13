From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-xmpp: create proper runtime environment
Date: Mon, 13 Aug 2018 18:44:00 +0000
Message-ID: <44729.c412622411@nixpkgs.nixlore.dev>
In-Reply-To: <44729@nixpkgs.nixlore.dev>
References: <44729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44729#issuecomment-412622411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44729&attempt_id=e1a5db15-2cb4-40a0-a459-720f54568fa6)

Attempted: weechat-xmpp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/148kb873w53dzd89p1pmrsx42i0hgpr2-weechat-jabber-2017-08-30
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/148kb873w53dzd89p1pmrsx42i0hgpr2-weechat-jabber-2017-08-30
checking for references to /build in /nix/store/148kb873w53dzd89p1pmrsx42i0hgpr2-weechat-jabber-2017-08-30...
/nix/store/148kb873w53dzd89p1pmrsx42i0hgpr2-weechat-jabber-2017-08-30
```
