From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 14 Nov 2018 02:27:08 +0000
Message-ID: <49791.c438514386@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-438514386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=e918c28b-42a0-4034-84e9-6a992aa5c3b2)

Attempted: php72Packages.apcu, php72Packages.apcu_bc

Partial log (click to expand)
```
Installing shared extensions:     /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
shrinking /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4...
/nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11
/nix/store/aqqq3rpb3hgw0yg72hskwv8d5ywxhdx3-php-apcu_bc-1.0.4
```
