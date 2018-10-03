From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: 0.6.0 -> 0.6.1
Date: Wed, 03 Oct 2018 07:50:19 +0000
Message-ID: <47710.c426543566@nixpkgs.nixlore.dev>
In-Reply-To: <47710@nixpkgs.nixlore.dev>
References: <47710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47710#issuecomment-426543566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47710&attempt_id=023d2e11-18b9-4409-9554-c8f389fabc04)

Attempted: zeal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1
shrinking /nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1/bin/zeal
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1/bin
patching script interpreter paths in /nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1
checking for references to /build in /nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/68yabh7nn7y0rxvh0972vhaj1mw7p6i7-zeal-0.6.1
```
