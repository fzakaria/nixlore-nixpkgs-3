From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.1 -> 1.3
Date: Thu, 12 Apr 2018 23:07:29 +0000
Message-ID: <38877.c380971073@nixpkgs.nixlore.dev>
In-Reply-To: <38877@nixpkgs.nixlore.dev>
References: <38877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38877#issuecomment-380971073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38877&attempt_id=af8395c5-3bce-4714-9725-d34f5985553b)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
shrinking /nix/store/ssiixd0b6pr6dp445sdgzp9ig2qnypkh-radare2-cutter-1.3/bin/Cutter
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssiixd0b6pr6dp445sdgzp9ig2qnypkh-radare2-cutter-1.3/bin
patching script interpreter paths in /nix/store/ssiixd0b6pr6dp445sdgzp9ig2qnypkh-radare2-cutter-1.3
checking for references to /build in /nix/store/ssiixd0b6pr6dp445sdgzp9ig2qnypkh-radare2-cutter-1.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/y17d4fyl6ggvgb2cpgmqp901h06dgwqy-radare2-2.5.0
/nix/store/ssiixd0b6pr6dp445sdgzp9ig2qnypkh-radare2-cutter-1.3
```
