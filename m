From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: init at 0.4
Date: Sat, 29 Sep 2018 07:36:44 +0000
Message-ID: <47414.c425624242@nixpkgs.nixlore.dev>
In-Reply-To: <47414@nixpkgs.nixlore.dev>
References: <47414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47414#issuecomment-425624242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47414&attempt_id=fe777c11-2c3b-4f65-935c-2d00d2c1296c)

Attempted: aws-env

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin
shrinking /nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin/bin/aws-env
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin/bin
patching script interpreter paths in /nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin
checking for references to /build in /nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/hirysfpkgwbmkjjqyrnahn48mnd3gyq8-aws-env-0.4-bin
```
