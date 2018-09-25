From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 8.0.0
Date: Tue, 25 Sep 2018 15:47:42 +0000
Message-ID: <47342.c424397463@nixpkgs.nixlore.dev>
In-Reply-To: <47342@nixpkgs.nixlore.dev>
References: <47342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47342#issuecomment-424397463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47342&attempt_id=dba2bdda-4a5c-4e9e-9bd1-8be70f4b596a)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rifpkrb54jnrvm26kcf0k6bz9bcgk0bz-boehm-gc-8.0.0-dev
patching script interpreter paths in /nix/store/rifpkrb54jnrvm26kcf0k6bz9bcgk0bz-boehm-gc-8.0.0-dev
checking for references to /build in /nix/store/rifpkrb54jnrvm26kcf0k6bz9bcgk0bz-boehm-gc-8.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1fw9jn5s7cpyx1bygvnyxd2al8db7lc9-boehm-gc-8.0.0-doc
patching script interpreter paths in /nix/store/1fw9jn5s7cpyx1bygvnyxd2al8db7lc9-boehm-gc-8.0.0-doc
checking for references to /build in /nix/store/1fw9jn5s7cpyx1bygvnyxd2al8db7lc9-boehm-gc-8.0.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/xr99b87nh8f9gplw7645yby4nimipwpi-boehm-gc-8.0.0-debug
patching script interpreter paths in /nix/store/xr99b87nh8f9gplw7645yby4nimipwpi-boehm-gc-8.0.0-debug
checking for references to /build in /nix/store/xr99b87nh8f9gplw7645yby4nimipwpi-boehm-gc-8.0.0-debug...
/nix/store/fg5mfc5ba3rlx2f0jpkgcb0352ks79wp-boehm-gc-8.0.0
```
