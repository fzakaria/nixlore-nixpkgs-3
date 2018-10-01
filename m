From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Mon, 01 Oct 2018 23:23:50 +0000
Message-ID: <47556.c426096340@nixpkgs.nixlore.dev>
In-Reply-To: <47556@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#issuecomment-426096340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47556&attempt_id=4562bfb8-6a65-4b64-a5d8-2baa61c28f09)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0/man to /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0
shrinking /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0/bin
patching script interpreter paths in /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0
checking for references to /build in /nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0...
/nix/store/mq81ah48s92xqnnsjqnsa3bbfyd3520p-fd-7.1.0
```
