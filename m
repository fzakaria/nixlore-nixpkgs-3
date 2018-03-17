From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jags: 4.1.0 -> 4.3.0
Date: Sat, 17 Mar 2018 07:18:12 +0000
Message-ID: <37224.c373900333@nixpkgs.nixlore.dev>
In-Reply-To: <37224@nixpkgs.nixlore.dev>
References: <37224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37224#issuecomment-373900333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37224&attempt_id=873190ec-24db-4d49-8100-99ec51fe68f3)

Attempted: jags

Partial log (click to expand)
```
shrinking /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/lib/JAGS/modules-4/dic.so
shrinking /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/lib/JAGS/modules-4/mix.so
shrinking /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/lib/libjrmath.so.0.0.0
shrinking /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/lib/libjags.so.4.0.3
gzipping man pages under /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/lib  /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/libexec  /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/bin 
patching script interpreter paths in /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0
/nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0/bin/jags: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-JAGS-4.3.0.drv-0 in /nix/store/l1501z3mvnsj2jnrzr1ynz5ga4awkvs3-JAGS-4.3.0...
```
