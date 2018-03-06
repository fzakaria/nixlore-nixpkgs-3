From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screen-message: clean up icon-theme.cache
Date: Tue, 06 Mar 2018 20:56:58 +0000
Message-ID: <36394.c370925347@nixpkgs.nixlore.dev>
In-Reply-To: <36394@nixpkgs.nixlore.dev>
References: <36394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36394#issuecomment-370925347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36394&attempt_id=e03aa6cc-d04c-42c5-98a4-25d4660b2f49)

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25
shrinking /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25/bin/sm
gzipping man pages under /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25/bin
patching script interpreter paths in /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25
checking for references to /build in /nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25...
/nix/store/vgbi7n8z1qwzsil5ryay2if3n14n5jaz-screen-message-0.25
```
