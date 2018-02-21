From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Wed, 21 Feb 2018 10:00:08 +0000
Message-ID: <35142.c367272879@nixpkgs.nixlore.dev>
In-Reply-To: <35142@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#issuecomment-367272879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35142&attempt_id=66433050-49df-4785-94b3-dc3ef37d9925)

Partial log (click to expand)
```
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mn4nppi2d2kkgkgnphaqw2ca6rmdvmh5-rpm-4.14.0-dev/lib
patching script interpreter paths in /nix/store/mn4nppi2d2kkgkgnphaqw2ca6rmdvmh5-rpm-4.14.0-dev
checking for references to /build in /nix/store/mn4nppi2d2kkgkgnphaqw2ca6rmdvmh5-rpm-4.14.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ga7i62yjlkr79mbgj7cn4r5x5qv72rdm-rpm-4.14.0-man
gzipping man pages under /nix/store/ga7i62yjlkr79mbgj7cn4r5x5qv72rdm-rpm-4.14.0-man/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ga7i62yjlkr79mbgj7cn4r5x5qv72rdm-rpm-4.14.0-man
checking for references to /build in /nix/store/ga7i62yjlkr79mbgj7cn4r5x5qv72rdm-rpm-4.14.0-man...
/nix/store/8w249j7s55dk7h8armzhy70rxfchdgw4-rpm-4.14.0
```
