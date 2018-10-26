From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.mysql-connector: 8.0.12 -> 8.0.13
Date: Fri, 26 Oct 2018 15:46:10 +0000
Message-ID: <49160.c433453124@nixpkgs.nixlore.dev>
In-Reply-To: <49160@nixpkgs.nixlore.dev>
References: <49160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49160#issuecomment-433453124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49160&attempt_id=8768209c-df68-45c7-a82a-3ba84e3d9f39)

Attempted: python36Packages.mysql-connector

Partial log (click to expand)
```
Installing collected packages: mysql-connector-python
Successfully installed mysql-connector-python-8.0.13
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/caqh1kgm281vfl6052ga40b09wam3i60-python3.6-mysql-connector-8.0.13
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/caqh1kgm281vfl6052ga40b09wam3i60-python3.6-mysql-connector-8.0.13/lib
patching script interpreter paths in /nix/store/caqh1kgm281vfl6052ga40b09wam3i60-python3.6-mysql-connector-8.0.13
checking for references to /build in /nix/store/caqh1kgm281vfl6052ga40b09wam3i60-python3.6-mysql-connector-8.0.13...
/nix/store/caqh1kgm281vfl6052ga40b09wam3i60-python3.6-mysql-connector-8.0.13
```
