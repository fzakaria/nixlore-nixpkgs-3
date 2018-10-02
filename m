From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 03:23:39 +0000
Message-ID: <46753.c426136382@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-426136382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=ea4ca967-4048-430a-acee-7206c8b1737c)

Attempted: openspin

Partial log (click to expand)
```
g++ -o ./build/openspin -Wall -g  ./build/openspin.o ./build/pathentry.o ./build/PropellerCompiler/libopenspin.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02
shrinking /nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02/bin/openspin
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02/bin
patching script interpreter paths in /nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02
checking for references to /build in /nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02...
/nix/store/675swkrz4r60vlgpbmafxy81c36280xd-openspin-unstable-2018-10-02
```
