From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Fri, 16 Nov 2018 15:03:20 +0000
Message-ID: <49791.c439420520@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-439420520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=eaed24ff-b030-490a-9986-1b652f9be04e)

Attempted: php72Packages.apcu_bc

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions install
Installing shared extensions:     /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
shrinking /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4...
/nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
```
