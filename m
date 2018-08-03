From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: use python3Packages
Date: Fri, 03 Aug 2018 14:05:28 +0000
Message-ID: <44401.c410264274@nixpkgs.nixlore.dev>
In-Reply-To: <44401@nixpkgs.nixlore.dev>
References: <44401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44401#issuecomment-410264274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44401&attempt_id=84a37156-c8e9-4d4a-8302-bcfee7485664)

Attempted: svtplay-dl

Partial log (click to expand)
```
install -m 755 svtplay-dl /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11/bin
install -m 644 svtplay-dl.1 /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11
gzipping man pages under /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11/bin
patching script interpreter paths in /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11
checking for references to /build in /nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11...
/nix/store/h5x263crfq3h8c73q74fjhfvpbsk3pms-svtplay-dl-1.9.11
```
