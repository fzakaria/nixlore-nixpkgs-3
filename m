From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Thu, 05 Jul 2018 17:20:36 +0000
Message-ID: <43074.c402794047@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#issuecomment-402794047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43074&attempt_id=96cad2bc-e365-49e6-b820-63c62c0c9812)

Attempted: apktool, emv, grepm, nix-generate-from-cpan, nixpkgs-lint

Partial log (click to expand)
```
cannot build derivation '/nix/store/85hw40bccmapnz4zxac76rwb5h7llzaj-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/s48mnd96gzblqvv5i0h78rgw79gj9h6g-gnome-vfs-2.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hv4nz6d66406zi0dpybkl10k4pivxm7a-pinentry-1.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dgm4a3yf14wnwm2z0bf9cfigybmj6b9c-gnupg-2.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f9f8shnzwlkm5mk8b0ihl5hi7acd8k58-openjdk-8u172b11.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9pvacih768gq2sfrkw6055khk44vg2f5-apktool-2.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/98scrsv6v8wbclkr7rbcqgrg5ka3p3c9-gpgme-1.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9w94d35mmxrp3fabmj08ca6jr22aangq-mutt-1.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/si3f7k388jlp12y7zws4psxmdq7v9kxr-grepm-0.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9pvacih768gq2sfrkw6055khk44vg2f5-apktool-2.3.3.drv', '/nix/store/si3f7k388jlp12y7zws4psxmdq7v9kxr-grepm-0.6.drv' failed
```
