From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Wed, 21 Feb 2018 10:01:52 +0000
Message-ID: <35142.c367273370@nixpkgs.nixlore.dev>
In-Reply-To: <35142@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#issuecomment-367273370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35142&attempt_id=34df71ef-44b4-4d2c-b016-60f6c71fab8c)

Partial log (click to expand)
```
/nix/store/kl1m27g6q9lfndh7rkwx1aiq3pbschgl-rpm-4.14.0/lib/rpm/rpmdb_loadcvt: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kl1m27g6q9lfndh7rkwx1aiq3pbschgl-rpm-4.14.0/lib/rpm/script.req: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
/nix/store/kl1m27g6q9lfndh7rkwx1aiq3pbschgl-rpm-4.14.0/lib/rpm/tgpg: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/76hzi26hj6la28j317qj1n4d9wiwf3ar-rpm-4.14.0-dev/lib
patching script interpreter paths in /nix/store/76hzi26hj6la28j317qj1n4d9wiwf3ar-rpm-4.14.0-dev
gzipping man pages under /nix/store/37x4i6iddzw6kr40gmvacs96ml9i9x1w-rpm-4.14.0-man/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/37x4i6iddzw6kr40gmvacs96ml9i9x1w-rpm-4.14.0-man
/nix/store/kl1m27g6q9lfndh7rkwx1aiq3pbschgl-rpm-4.14.0
```
