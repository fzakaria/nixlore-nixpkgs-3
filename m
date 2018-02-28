From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofree: 1.1.0 -> 1.1.1
Date: Wed, 28 Feb 2018 05:24:22 +0000
Message-ID: <36104.c369125534@nixpkgs.nixlore.dev>
In-Reply-To: <36104@nixpkgs.nixlore.dev>
References: <36104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36104#issuecomment-369125534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36104&attempt_id=276cfe44-952b-4d6b-85cd-70e56fef127d)

Partial log (click to expand)
```
gcc  -o zerofree zerofree.c -lext2fs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1
shrinking /nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1/bin/zerofree
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1/bin 
patching script interpreter paths in /nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1
checking for references to /tmp/nix-build-zerofree-1.1.1.drv-0 in /nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1...
/nix/store/izfdcr9hld3rmcwcmvwfv9mc2pd414x3-zerofree-1.1.1
```
