From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Sat, 08 Sep 2018 10:49:12 +0000
Message-ID: <46346.c419632019@nixpkgs.nixlore.dev>
In-Reply-To: <46346@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#issuecomment-419632019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46346&attempt_id=0d3b112b-6cdf-4f1b-a101-7e8f50d9769a)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jnav7rk8nqmxisa048y5hjcdn2daihsh-cryptsetup-2.0.4-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnav7rk8nqmxisa048y5hjcdn2daihsh-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/jnav7rk8nqmxisa048y5hjcdn2daihsh-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/jnav7rk8nqmxisa048y5hjcdn2daihsh-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/z8imk9ck1w6g1ydj0bcgwvy1lhcchxkv-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/z8imk9ck1w6g1ydj0bcgwvy1lhcchxkv-cryptsetup-2.0.4-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z8imk9ck1w6g1ydj0bcgwvy1lhcchxkv-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/z8imk9ck1w6g1ydj0bcgwvy1lhcchxkv-cryptsetup-2.0.4-man...
```
