From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 1.98 -> 1.98a
Date: Thu, 14 Jun 2018 16:27:32 +0000
Message-ID: <42026.c397356583@nixpkgs.nixlore.dev>
In-Reply-To: <42026@nixpkgs.nixlore.dev>
References: <42026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42026#issuecomment-397356583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42026&attempt_id=76484132-105f-4bf0-83f7-cad841be7693)

Attempted: blink1-tool

Partial log (click to expand)
```
install -D blink1-lib.h /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a/include/blink1-lib.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a
shrinking /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a/lib/libblink1.so
shrinking /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a/bin/blink1-tool
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a/lib  /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a/bin
patching script interpreter paths in /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a
checking for references to /build in /nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a...
/nix/store/ip9m3wy56x72ds8pc4cvg1xyc11zfrsy-blink1-1.98a
```
