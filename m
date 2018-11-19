From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.434 -> 0.10.446
Date: Mon, 19 Nov 2018 13:05:03 +0000
Message-ID: <50717.c439886001@nixpkgs.nixlore.dev>
In-Reply-To: <50717@nixpkgs.nixlore.dev>
References: <50717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50717#issuecomment-439886001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50717&attempt_id=13682cea-58f1-44dc-b2ff-4ce8cf10b92a)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9kn717ydr6083c6fraspr7dxfcnv5mc-jackett-0.10.446/bin
patching script interpreter paths in /nix/store/b9kn717ydr6083c6fraspr7dxfcnv5mc-jackett-0.10.446
/nix/store/b9kn717ydr6083c6fraspr7dxfcnv5mc-jackett-0.10.446/share/jackett-0.10.446/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/b9kn717ydr6083c6fraspr7dxfcnv5mc-jackett-0.10.446
```
