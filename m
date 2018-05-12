From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: 0.12.2 -> 0.13.0
Date: Sat, 12 May 2018 21:29:23 +0000
Message-ID: <40408.c388584299@nixpkgs.nixlore.dev>
In-Reply-To: <40408@nixpkgs.nixlore.dev>
References: <40408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40408#issuecomment-388584299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40408&attempt_id=adf844b5-75c0-4ae5-8f65-1007b5c5db6c)

Attempted: xsv

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr4rr9aym8lmyl1v4qaiwxmka1dyybzg-xsv-0.13.0/bin
patching script interpreter paths in /nix/store/wr4rr9aym8lmyl1v4qaiwxmka1dyybzg-xsv-0.13.0
/nix/store/wr4rr9aym8lmyl1v4qaiwxmka1dyybzg-xsv-0.13.0
```
