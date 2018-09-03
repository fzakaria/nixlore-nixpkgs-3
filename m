From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at 0.25.1
Date: Mon, 03 Sep 2018 23:00:55 +0000
Message-ID: <45963.c418202975@nixpkgs.nixlore.dev>
In-Reply-To: <45963@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963#issuecomment-418202975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45963&attempt_id=5a67cd29-7d76-4f8c-8435-2cd175b38eff)

Attempted: uefitool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1
shrinking /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1/bin/UEFIReplace
shrinking /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1/bin/UEFIPatch
shrinking /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1/bin/UEFITool
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1/bin
patching script interpreter paths in /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1
checking for references to /build in /nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1...
postPatchMkspecs
/nix/store/57y410c2q62ix6dvm3m8algjj26f9hli-UEFITool-0.25.1
```
