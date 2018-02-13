From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 02:51:23 +0000
Message-ID: <34916.c365134775@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365134775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34916&attempt_id=66c5035f-5c2c-417a-a163-9ecc66aac731)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/i8y9d92h61dfpvimvw0zn70906c8w2am-xz-5.2.3/lib
checking for references to /build in /nix/store/i8y9d92h61dfpvimvw0zn70906c8w2am-xz-5.2.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/6y82lnxb1qrv9yd8xgzrwjvcdgg5jv36-xz-5.2.3-man
gzipping man pages under /nix/store/6y82lnxb1qrv9yd8xgzrwjvcdgg5jv36-xz-5.2.3-man/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/6y82lnxb1qrv9yd8xgzrwjvcdgg5jv36-xz-5.2.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/nsk6id9cy08aw0imhmycd4bqs0wd6c53-xz-5.2.3-doc
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/nsk6id9cy08aw0imhmycd4bqs0wd6c53-xz-5.2.3-doc...
/nix/store/z346cdfnvn4ihf9bwqqff99pzwr33xqr-xz-5.2.3-bin
```
