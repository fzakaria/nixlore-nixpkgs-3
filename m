From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kythe: Add missing executable, fix rpath and symlink executables into bin
Date: Wed, 21 Nov 2018 14:32:18 +0000
Message-ID: <50882.c440681852@nixpkgs.nixlore.dev>
In-Reply-To: <50882@nixpkgs.nixlore.dev>
References: <50882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50882#issuecomment-440681852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50882&attempt_id=beffc124-dda8-4a85-ad18-b4766706234a)

Attempted: kythe

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppfx6sc9xh88bl0gkcgksyjzmipn21vh-kythe-0.0.28/bin
patching script interpreter paths in /nix/store/ppfx6sc9xh88bl0gkcgksyjzmipn21vh-kythe-0.0.28
/nix/store/ppfx6sc9xh88bl0gkcgksyjzmipn21vh-kythe-0.0.28/extractors/javac-wrapper.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ppfx6sc9xh88bl0gkcgksyjzmipn21vh-kythe-0.0.28...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/ppfx6sc9xh88bl0gkcgksyjzmipn21vh-kythe-0.0.28
```
