From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:47:43 +0000
Message-ID: <40752.c390399617@nixpkgs.nixlore.dev>
In-Reply-To: <40752@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#issuecomment-390399617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40752&attempt_id=c0ce08b2-78ea-40c3-82c7-ae498be1a669)

Attempted: alacritty

Partial log (click to expand)
```
test src/meter.rs - meter (line 21) ... ok

test result: ok. 1 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5ddf7a99i3ridri9k647cs72c1a273p-alacritty-unstable-2018-05-09/bin
patching script interpreter paths in /nix/store/y5ddf7a99i3ridri9k647cs72c1a273p-alacritty-unstable-2018-05-09
/nix/store/y5ddf7a99i3ridri9k647cs72c1a273p-alacritty-unstable-2018-05-09
```
