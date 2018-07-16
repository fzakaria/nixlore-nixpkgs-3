From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at 0.11.0
Date: Mon, 16 Jul 2018 21:51:03 +0000
Message-ID: <43644.c405392967@nixpkgs.nixlore.dev>
In-Reply-To: <43644@nixpkgs.nixlore.dev>
References: <43644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43644#issuecomment-405392967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43644&attempt_id=c04ee9c1-0b27-4629-8bd6-44204ad87b43)

Attempted: ksonnet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin
shrinking /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin/bin/ks
shrinking /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin/bin/generate
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin/bin
patching script interpreter paths in /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin
checking for references to /build in /nix/store/281is3gff2z7vrn09wsn90zhsji725mm-ksonnet-0.11.0-bin...
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
```
