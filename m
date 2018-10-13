From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-{headers,loader}: lock revs, update sha256 after bump
Date: Sat, 13 Oct 2018 18:17:42 +0000
Message-ID: <48329.c429563770@nixpkgs.nixlore.dev>
In-Reply-To: <48329@nixpkgs.nixlore.dev>
References: <48329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48329#issuecomment-429563770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48329&attempt_id=fd83a3f3-7e8d-4cd0-b43a-84e63076ba04)

Attempted: vulkan-headers, vulkan-loader

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/pqlr5xlm1dnn2vhngnpy2wg3ilhg3xyd-vulkan-loader-1.1.85/lib
patching script interpreter paths in /nix/store/pqlr5xlm1dnn2vhngnpy2wg3ilhg3xyd-vulkan-loader-1.1.85
checking for references to /build in /nix/store/pqlr5xlm1dnn2vhngnpy2wg3ilhg3xyd-vulkan-loader-1.1.85...
shrinking RPATHs of ELF executables and libraries in /nix/store/95ib00ssi9frhrl7p2sijjmsfd9nk4ly-vulkan-loader-1.1.85-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/95ib00ssi9frhrl7p2sijjmsfd9nk4ly-vulkan-loader-1.1.85-dev/lib
patching script interpreter paths in /nix/store/95ib00ssi9frhrl7p2sijjmsfd9nk4ly-vulkan-loader-1.1.85-dev
checking for references to /build in /nix/store/95ib00ssi9frhrl7p2sijjmsfd9nk4ly-vulkan-loader-1.1.85-dev...
/nix/store/82b2k5ij7y6pibibb5gjgmn760bj30lp-vulkan-headers-1.1.85
/nix/store/pqlr5xlm1dnn2vhngnpy2wg3ilhg3xyd-vulkan-loader-1.1.85
```
