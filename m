From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-guide: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 05:00:07 +0000
Message-ID: <43173.c403262602@nixpkgs.nixlore.dev>
In-Reply-To: <43173@nixpkgs.nixlore.dev>
References: <43173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43173#issuecomment-403262602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43173&attempt_id=214ca892-e20f-4613-845a-99a630ba9224)

Attempted: mate.mate-user-guide

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/mkdir -p '/nix/store/qick6hfvgs0vzn0sqr3c5l63x5xqmj8r-mate-user-guide-1.21.0/share/applications'
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 mate-user-guide.desktop '/nix/store/qick6hfvgs0vzn0sqr3c5l63x5xqmj8r-mate-user-guide-1.21.0/share/applications'
make[2]: Leaving directory '/tmp/nix-build-mate-user-guide-1.21.0.drv-0/mate-user-guide-1.21.0'
make[1]: Leaving directory '/tmp/nix-build-mate-user-guide-1.21.0.drv-0/mate-user-guide-1.21.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qick6hfvgs0vzn0sqr3c5l63x5xqmj8r-mate-user-guide-1.21.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qick6hfvgs0vzn0sqr3c5l63x5xqmj8r-mate-user-guide-1.21.0
checking for references to /tmp/nix-build-mate-user-guide-1.21.0.drv-0 in /nix/store/qick6hfvgs0vzn0sqr3c5l63x5xqmj8r-mate-user-guide-1.21.0...
```
