From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 16 -> 17
Date: Thu, 09 Aug 2018 01:05:01 +0000
Message-ID: <44786.c411603934@nixpkgs.nixlore.dev>
In-Reply-To: <44786@nixpkgs.nixlore.dev>
References: <44786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44786#issuecomment-411603934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44786&attempt_id=809c26b6-e8c4-4be0-88f9-a4c9e3a2a484)

Attempted: efibootmgr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17
shrinking /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/sbin/efibootdump
shrinking /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/sbin/efibootmgr
gzipping man pages under /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/sbin
patching script interpreter paths in /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17
checking for references to /build in /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17...
moving /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/sbin/* to /nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17/bin
/nix/store/r9ldj98rgmxzh5y64n48bissyfxgx8hf-efibootmgr-17
```
