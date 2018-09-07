From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semodule-utils: init at 2.7
Date: Fri, 07 Sep 2018 12:28:06 +0000
Message-ID: <46028.c419424027@nixpkgs.nixlore.dev>
In-Reply-To: <46028@nixpkgs.nixlore.dev>
References: <46028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46028#issuecomment-419424027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46028&attempt_id=4d6d0271-b2a4-41ce-87fd-3815464cd0b0)

Attempted: semodule-utils

Partial log (click to expand)
```
shrinking /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/bin/semodule_package
shrinking /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/bin/semodule_unpackage
shrinking /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/bin/semodule_deps
shrinking /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/bin/semodule_link
gzipping man pages under /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7/bin
patching script interpreter paths in /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7
checking for references to /build in /nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7...
/nix/store/c3g0yfshr0a3nxfd5mcqaj5g6cmrqagn-semodule-utils-2.7
```
