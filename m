From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.0 -> 3.2.1, enable tests, now uses libidn2
Date: Mon, 29 Oct 2018 13:11:59 +0000
Message-ID: <49390.c433904162@nixpkgs.nixlore.dev>
In-Reply-To: <49390@nixpkgs.nixlore.dev>
References: <49390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49390#issuecomment-433904162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49390&attempt_id=9485b298-2027-4d5a-9833-479b89fb2b1f)

Attempted: gmime3

Partial log (click to expand)
```
shrinking /nix/store/r2ya09yca7vsyq0i9mx04vs181c9vq0s-gmime-3.2.1/lib/libgmime-3.0.so.0.201.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2ya09yca7vsyq0i9mx04vs181c9vq0s-gmime-3.2.1/lib
patching script interpreter paths in /nix/store/r2ya09yca7vsyq0i9mx04vs181c9vq0s-gmime-3.2.1
checking for references to /build in /nix/store/r2ya09yca7vsyq0i9mx04vs181c9vq0s-gmime-3.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/5ikh4q28z7rvajs6bnpavrpx8qwn90yl-gmime-3.2.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ikh4q28z7rvajs6bnpavrpx8qwn90yl-gmime-3.2.1-dev/lib
patching script interpreter paths in /nix/store/5ikh4q28z7rvajs6bnpavrpx8qwn90yl-gmime-3.2.1-dev
checking for references to /build in /nix/store/5ikh4q28z7rvajs6bnpavrpx8qwn90yl-gmime-3.2.1-dev...
```
