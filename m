From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libkeepass: init at 0.3.0
Date: Fri, 24 Aug 2018 07:49:07 +0000
Message-ID: <45528.c415681090@nixpkgs.nixlore.dev>
In-Reply-To: <45528@nixpkgs.nixlore.dev>
References: <45528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45528#issuecomment-415681090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45528&attempt_id=9965bbb4-089f-4678-8ad6-1492fe013afe)

Attempted: python2.pkgs.libkeepass, python3.pkgs.libkeepass

Partial log (click to expand)
```
Successfully installed libkeepass-0.3.0
/build/libkeepass-0.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wr2dw9kri93fp02lkgvkh6yb16fqvxnj-python3.6-libkeepass-0.3.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr2dw9kri93fp02lkgvkh6yb16fqvxnj-python3.6-libkeepass-0.3.0/lib
patching script interpreter paths in /nix/store/wr2dw9kri93fp02lkgvkh6yb16fqvxnj-python3.6-libkeepass-0.3.0
checking for references to /build in /nix/store/wr2dw9kri93fp02lkgvkh6yb16fqvxnj-python3.6-libkeepass-0.3.0...
/nix/store/i781yfjj0kdrabgxi11yk9wqq9n4xgz9-python2.7-libkeepass-0.3.0
/nix/store/wr2dw9kri93fp02lkgvkh6yb16fqvxnj-python3.6-libkeepass-0.3.0
```
