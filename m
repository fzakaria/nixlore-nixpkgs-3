From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:06:21 +0000
Message-ID: <45682.c417212547@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417212547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45682&attempt_id=b74b325c-0d9f-44ae-94eb-545e73560640)

Attempted: opencolorio

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7bb3vk6ab2p4srwfy2h5q5j89az36f3w-opencolorio-1.1.0/lib
patching script interpreter paths in /nix/store/7bb3vk6ab2p4srwfy2h5q5j89az36f3w-opencolorio-1.1.0
/nix/store/7bb3vk6ab2p4srwfy2h5q5j89az36f3w-opencolorio-1.1.0/share/ocio/setup_ocio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7bb3vk6ab2p4srwfy2h5q5j89az36f3w-opencolorio-1.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/1xcadai6hx5qbqkhyspndah35nrpqdvk-opencolorio-1.1.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xcadai6hx5qbqkhyspndah35nrpqdvk-opencolorio-1.1.0-dev/lib
patching script interpreter paths in /nix/store/1xcadai6hx5qbqkhyspndah35nrpqdvk-opencolorio-1.1.0-dev
checking for references to /build in /nix/store/1xcadai6hx5qbqkhyspndah35nrpqdvk-opencolorio-1.1.0-dev...
/nix/store/5piphssi5rg049mm4jbfmqsavxcz1735-opencolorio-1.1.0-bin
```
