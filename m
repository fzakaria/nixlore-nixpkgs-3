From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.98 -> 0.99
Date: Sat, 27 Oct 2018 04:31:33 +0000
Message-ID: <49209.c433589927@nixpkgs.nixlore.dev>
In-Reply-To: <49209@nixpkgs.nixlore.dev>
References: <49209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49209#issuecomment-433589927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49209&attempt_id=549bb178-6464-4d26-bc2c-b6b0cb2759b2)

Attempted: openisns

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/8gf2ii0a8ddnxa8bwqxr904cxd5ysgd6-open-isns-0.99
checking for references to /build in /nix/store/8gf2ii0a8ddnxa8bwqxr904cxd5ysgd6-open-isns-0.99...
moving /nix/store/8gf2ii0a8ddnxa8bwqxr904cxd5ysgd6-open-isns-0.99/sbin/* to /nix/store/8gf2ii0a8ddnxa8bwqxr904cxd5ysgd6-open-isns-0.99/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/33j0y0r8f24j4g046vyvzn70kpmbqazj-open-isns-0.99-lib
shrinking /nix/store/33j0y0r8f24j4g046vyvzn70kpmbqazj-open-isns-0.99-lib/lib/libisns.so.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/33j0y0r8f24j4g046vyvzn70kpmbqazj-open-isns-0.99-lib/lib
patching script interpreter paths in /nix/store/33j0y0r8f24j4g046vyvzn70kpmbqazj-open-isns-0.99-lib
checking for references to /build in /nix/store/33j0y0r8f24j4g046vyvzn70kpmbqazj-open-isns-0.99-lib...
/nix/store/8gf2ii0a8ddnxa8bwqxr904cxd5ysgd6-open-isns-0.99
```
