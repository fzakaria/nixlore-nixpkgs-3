From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.7.2 -> 0.8.0
Date: Tue, 27 Feb 2018 06:16:49 +0000
Message-ID: <35819.c368759784@nixpkgs.nixlore.dev>
In-Reply-To: <35819@nixpkgs.nixlore.dev>
References: <35819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35819#issuecomment-368759784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35819&attempt_id=4b05b649-7444-46c7-83d9-d1a78ef85822)

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev/lib/pkgconfig/xkbcommon-x11.pc' includedir to output /nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev
Patching '/nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev/lib/pkgconfig/xkbcommon.pc' includedir to output /nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf83khd42hwwz26vx1rlpl37kbpvqv0g-libxkbcommon-0.8.0/lib
patching script interpreter paths in /nix/store/hf83khd42hwwz26vx1rlpl37kbpvqv0g-libxkbcommon-0.8.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev/lib
patching script interpreter paths in /nix/store/x3g7bl6rzv36wa302b99pxw33dgndwz6-libxkbcommon-0.8.0-dev
/nix/store/hf83khd42hwwz26vx1rlpl37kbpvqv0g-libxkbcommon-0.8.0
```
