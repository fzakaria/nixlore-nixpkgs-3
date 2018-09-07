From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.5 -> 1.7.2
Date: Fri, 07 Sep 2018 15:55:00 +0000
Message-ID: <46203.c419484250@nixpkgs.nixlore.dev>
In-Reply-To: <46203@nixpkgs.nixlore.dev>
References: <46203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46203#issuecomment-419484250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46203&attempt_id=c2831334-f012-4d39-a8ed-e620cfad923a)

Attempted: php71Packages.composer, php72Packages.composer

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2/libexec  /nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2/bin
patching script interpreter paths in /nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2
checking for references to /build in /nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2...
/nix/store/mnsrimqb8sla48p6y7afdc8sjas5lpcx-composer-1.7.2
/nix/store/8rx8q6cchdx97n8wrcl6l9g1mfw3nzm4-composer-1.7.2
```
