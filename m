From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: 1.12.3 -> 1.14.2
Date: Mon, 19 Mar 2018 02:55:29 +0000
Message-ID: <37343.c374087040@nixpkgs.nixlore.dev>
In-Reply-To: <37343@nixpkgs.nixlore.dev>
References: <37343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37343#issuecomment-374087040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37343&attempt_id=2204a6db-976d-4858-8267-478daf53d3a1)

Attempted: libv4l

Partial log (click to expand)
```
shrinking /nix/store/zdmng3nnqsxbwcszqv93287mg4kz7mns-v4l-utils-1.14.2/lib/libdvbv5.so.0.0.0
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdmng3nnqsxbwcszqv93287mg4kz7mns-v4l-utils-1.14.2/lib
patching script interpreter paths in /nix/store/zdmng3nnqsxbwcszqv93287mg4kz7mns-v4l-utils-1.14.2
checking for references to /build in /nix/store/zdmng3nnqsxbwcszqv93287mg4kz7mns-v4l-utils-1.14.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/7z5k61wzag8jg7f3zblg2b4wvk1xkg68-v4l-utils-1.14.2-dev
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7z5k61wzag8jg7f3zblg2b4wvk1xkg68-v4l-utils-1.14.2-dev/lib
patching script interpreter paths in /nix/store/7z5k61wzag8jg7f3zblg2b4wvk1xkg68-v4l-utils-1.14.2-dev
checking for references to /build in /nix/store/7z5k61wzag8jg7f3zblg2b4wvk1xkg68-v4l-utils-1.14.2-dev...
```
