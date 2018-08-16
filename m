From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsstv: init 9.2.6
Date: Thu, 16 Aug 2018 00:57:07 +0000
Message-ID: <44323.c413387358@nixpkgs.nixlore.dev>
In-Reply-To: <44323@nixpkgs.nixlore.dev>
References: <44323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44323#issuecomment-413387358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44323&attempt_id=7f5c11bb-04d1-4cc1-90ab-c9f65730a231)

Attempted: qsstv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6
shrinking /nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6/bin/qsstv
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6/bin
patching script interpreter paths in /nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6
checking for references to /build in /nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/c9lzgc9nrjhh9522ci6liimmyalv983q-qsstv-9.2.6
```
