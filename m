From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Fri, 16 Nov 2018 15:15:07 +0000
Message-ID: <49791.c439424426@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-439424426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=7b145b65-7df9-4ed1-9bc2-42c8009bac6b)

Attempted: php72Packages.apcu

Partial log (click to expand)
```
shrinking /nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11/lib/php/extensions/apcu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11/lib
patching script interpreter paths in /nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11
checking for references to /build in /nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/w0y96lhdfr1k5sigra685gmbwsip4k6q-php-apcu-5.1.11-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w0y96lhdfr1k5sigra685gmbwsip4k6q-php-apcu-5.1.11-dev
checking for references to /build in /nix/store/w0y96lhdfr1k5sigra685gmbwsip4k6q-php-apcu-5.1.11-dev...
/nix/store/3gxzx72grgnhv7pyz8icd84rqfh4x79j-php-apcu-5.1.11
```
