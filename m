From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.32.0 -> 1.34.0
Date: Thu, 18 Oct 2018 14:43:57 +0000
Message-ID: <48666.c431036610@nixpkgs.nixlore.dev>
In-Reply-To: <48666@nixpkgs.nixlore.dev>
References: <48666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48666#issuecomment-431036610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48666&attempt_id=d684a656-0626-4084-b365-d743c7a493c3)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk42xv3qya6acla5fz32c7hb94pvwqwq-nghttp2-1.34.0-dev/lib
patching script interpreter paths in /nix/store/vk42xv3qya6acla5fz32c7hb94pvwqwq-nghttp2-1.34.0-dev
checking for references to /build in /nix/store/vk42xv3qya6acla5fz32c7hb94pvwqwq-nghttp2-1.34.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cfy64nqmgyfsbxk29jcnhx6r2mhm6bhz-nghttp2-1.34.0-lib
shrinking /nix/store/cfy64nqmgyfsbxk29jcnhx6r2mhm6bhz-nghttp2-1.34.0-lib/lib/libnghttp2.so.14.17.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfy64nqmgyfsbxk29jcnhx6r2mhm6bhz-nghttp2-1.34.0-lib/lib
patching script interpreter paths in /nix/store/cfy64nqmgyfsbxk29jcnhx6r2mhm6bhz-nghttp2-1.34.0-lib
checking for references to /build in /nix/store/cfy64nqmgyfsbxk29jcnhx6r2mhm6bhz-nghttp2-1.34.0-lib...
```
