From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-dit: Fix darwin build
Date: Sun, 20 May 2018 10:03:11 +0000
Message-ID: <40802.c390470156@nixpkgs.nixlore.dev>
In-Reply-To: <40802@nixpkgs.nixlore.dev>
References: <40802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40802#issuecomment-390470156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40802&attempt_id=f2718a07-c92f-4e71-a914-b17414877cae)

Attempted: gitAndTools.git-dit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/phg1jxv0fcm1zsbhjj1726rg1kqil06r-git-dit-0.4.0/bin
patching script interpreter paths in /nix/store/phg1jxv0fcm1zsbhjj1726rg1kqil06r-git-dit-0.4.0
/nix/store/phg1jxv0fcm1zsbhjj1726rg1kqil06r-git-dit-0.4.0
```
