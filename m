From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gucci: init at 0.1.0
Date: Wed, 07 Nov 2018 08:13:54 +0000
Message-ID: <49813.c436539937@nixpkgs.nixlore.dev>
In-Reply-To: <49813@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813#issuecomment-436539937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49813&attempt_id=0bc4fb42-cd54-46ff-beb7-6c063425c0fe)

Attempted: gucci

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin
shrinking /nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin/bin/gucci
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin/bin
patching script interpreter paths in /nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin
checking for references to /build in /nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin...
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/ggv5r0dzpgf9vqq8mcbcvvb9rbsp5v9k-gucci-0.1.0-bin
```
