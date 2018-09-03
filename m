From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-get: 0.3.1 -> 0.3.2
Date: Mon, 03 Sep 2018 18:19:14 +0000
Message-ID: <45975.c418172733@nixpkgs.nixlore.dev>
In-Reply-To: <45975@nixpkgs.nixlore.dev>
References: <45975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45975#issuecomment-418172733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45975&attempt_id=44a826ca-9338-48f8-9d61-c7d7ee97d790)

Attempted: pirate-get

Partial log (click to expand)
```
Successfully installed pirate-get-0.3.2
/build/pirate-get-0.3.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2/lib  /nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2/bin
patching script interpreter paths in /nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2
checking for references to /build in /nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2...
wrapping `/nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2/bin/pirate-get'...
/nix/store/i4ip7iv2yjbqh6vgkkx811b0by66rdms-pirate-get-0.3.2
```
