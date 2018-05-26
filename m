From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.5 -> 7.2.6
Date: Sat, 26 May 2018 18:11:17 +0000
Message-ID: <41105.c392278382@nixpkgs.nixlore.dev>
In-Reply-To: <41105@nixpkgs.nixlore.dev>
References: <41105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41105#issuecomment-392278382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41105&attempt_id=ff2eab3d-d715-4dda-8f63-8ff437da1a27)

Attempted: php

Partial log (click to expand)
```
/nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6...
moving /nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6/sbin/* to /nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gy6ikxh2ly24wcp5rwlwz8r7hn8n1kfq-php-7.2.6-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gy6ikxh2ly24wcp5rwlwz8r7hn8n1kfq-php-7.2.6-dev
checking for references to /build in /nix/store/gy6ikxh2ly24wcp5rwlwz8r7hn8n1kfq-php-7.2.6-dev...
/nix/store/25l2hz7njpg9glpmslcadkgqwai5f77s-php-7.2.6
```
