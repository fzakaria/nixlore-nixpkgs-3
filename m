From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.22 -> 1.23
Date: Wed, 06 Jun 2018 05:41:19 +0000
Message-ID: <41530.c394946588@nixpkgs.nixlore.dev>
In-Reply-To: <41530@nixpkgs.nixlore.dev>
References: <41530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41530#issuecomment-394946588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41530&attempt_id=223505bf-500c-42e1-bcb4-9acbd63fd115)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/mkdir -p '/nix/store/4kp0wjai2axwbzy1l7cqapladssywb3d-pkcs11-helper-1.23/share/doc/pkcs11-helper'
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 README COPYING.GPL COPYING.BSD COPYING '/nix/store/4kp0wjai2axwbzy1l7cqapladssywb3d-pkcs11-helper-1.23/share/doc/pkcs11-helper'
make[2]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.23.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.23.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/4kp0wjai2axwbzy1l7cqapladssywb3d-pkcs11-helper-1.23/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4kp0wjai2axwbzy1l7cqapladssywb3d-pkcs11-helper-1.23/lib
patching script interpreter paths in /nix/store/4kp0wjai2axwbzy1l7cqapladssywb3d-pkcs11-helper-1.23
```
