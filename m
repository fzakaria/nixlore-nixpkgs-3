From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 03:23:33 +0000
Message-ID: <46753.c426136367@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-426136367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=be050c60-9cc4-42ea-82f3-cc06cc9c814b)

Attempted: openspin

Partial log (click to expand)
```
g++ -o ./build/openspin -Wall -g  ./build/openspin.o ./build/pathentry.o ./build/PropellerCompiler/libopenspin.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02
shrinking /nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02/bin/openspin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02/bin
patching script interpreter paths in /nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02
checking for references to /build in /nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02...
/nix/store/6yd2pdpymilvzdald2dc71gdwhw6c6hf-openspin-unstable-2018-10-02
```
