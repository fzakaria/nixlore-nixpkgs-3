From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 1.0.0 -> 1.0.1
Date: Fri, 23 Feb 2018 12:57:43 +0000
Message-ID: <35385.c368002248@nixpkgs.nixlore.dev>
In-Reply-To: <35385@nixpkgs.nixlore.dev>
References: <35385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35385#issuecomment-368002248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35385&attempt_id=511a1d78-f6ee-4062-b6f7-e20e7ad9b969)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/992lfnlyv31zcz1vxa7gpaqb7pgv71y2-oxipng-1.0.1/bin
patching script interpreter paths in /nix/store/992lfnlyv31zcz1vxa7gpaqb7pgv71y2-oxipng-1.0.1
/nix/store/992lfnlyv31zcz1vxa7gpaqb7pgv71y2-oxipng-1.0.1
```
