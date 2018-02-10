From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.2.0 -> 6.3.0
Date: Sat, 10 Feb 2018 23:57:01 +0000
Message-ID: <34820.c364706216@nixpkgs.nixlore.dev>
In-Reply-To: <34820@nixpkgs.nixlore.dev>
References: <34820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34820#issuecomment-364706216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34820&attempt_id=45044b7c-cb45-4da0-b4b7-fc59bd2f1e32)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
moving /nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0/man to /nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0/share/man
gzipping man pages under /nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0/bin
patching script interpreter paths in /nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0
/nix/store/g6g4947ap2gpzmsj7v3dy0vj8zjvqnym-fd-6.3.0
```
