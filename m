From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.0.0 -> 6.0.1
Date: Thu, 06 Sep 2018 17:28:12 +0000
Message-ID: <46170.c419176615@nixpkgs.nixlore.dev>
In-Reply-To: <46170@nixpkgs.nixlore.dev>
References: <46170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46170#issuecomment-419176615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46170&attempt_id=3685a763-146d-4727-a762-37536a76e967)

Attempted: varnish6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bv43dsf1nhpnp5hmishnf35byl824a5i-varnish-6.0.1-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bv43dsf1nhpnp5hmishnf35byl824a5i-varnish-6.0.1-dev/lib
patching script interpreter paths in /nix/store/bv43dsf1nhpnp5hmishnf35byl824a5i-varnish-6.0.1-dev
checking for references to /build in /nix/store/bv43dsf1nhpnp5hmishnf35byl824a5i-varnish-6.0.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6kcna3fp27jswx0bc9z3nk6v02nm3mc7-varnish-6.0.1-man
gzipping man pages under /nix/store/6kcna3fp27jswx0bc9z3nk6v02nm3mc7-varnish-6.0.1-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6kcna3fp27jswx0bc9z3nk6v02nm3mc7-varnish-6.0.1-man
checking for references to /build in /nix/store/6kcna3fp27jswx0bc9z3nk6v02nm3mc7-varnish-6.0.1-man...
```
