From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: fix darwin build
Date: Tue, 03 Apr 2018 17:02:29 +0000
Message-ID: <38384.c378323080@nixpkgs.nixlore.dev>
In-Reply-To: <38384@nixpkgs.nixlore.dev>
References: <38384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38384#issuecomment-378323080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38384&attempt_id=5e03e0c5-e657-4736-8860-93534e6fd832)

Attempted: tectonic

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/773kmzhyy549y4g217hbmfjx8dv8x246-tectonic-0.1.7/bin
patching script interpreter paths in /nix/store/773kmzhyy549y4g217hbmfjx8dv8x246-tectonic-0.1.7
/nix/store/773kmzhyy549y4g217hbmfjx8dv8x246-tectonic-0.1.7
```
