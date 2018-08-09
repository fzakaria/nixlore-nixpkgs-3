From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeep: fix build
Date: Thu, 09 Aug 2018 22:08:58 +0000
Message-ID: <44843.c411913880@nixpkgs.nixlore.dev>
In-Reply-To: <44843@nixpkgs.nixlore.dev>
References: <44843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44843#issuecomment-411913880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44843&attempt_id=84321a89-ac8c-4471-a36f-10e8c3dab658)

Attempted: python3Packages.zeep

Partial log (click to expand)
```
Installing collected packages: zeep
Successfully installed zeep-3.0.0
/build/zeep-3.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z6xdif74pq2yfmc3l0ian2gsz7bmzb7h-python3.6-zeep-3.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6xdif74pq2yfmc3l0ian2gsz7bmzb7h-python3.6-zeep-3.0.0/lib
patching script interpreter paths in /nix/store/z6xdif74pq2yfmc3l0ian2gsz7bmzb7h-python3.6-zeep-3.0.0
checking for references to /build in /nix/store/z6xdif74pq2yfmc3l0ian2gsz7bmzb7h-python3.6-zeep-3.0.0...
/nix/store/z6xdif74pq2yfmc3l0ian2gsz7bmzb7h-python3.6-zeep-3.0.0
```
