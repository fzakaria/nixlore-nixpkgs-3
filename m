From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.7 -> 2.6.8
Date: Fri, 07 Sep 2018 00:44:53 +0000
Message-ID: <46247.c419285267@nixpkgs.nixlore.dev>
In-Reply-To: <46247@nixpkgs.nixlore.dev>
References: <46247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46247#issuecomment-419285267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46247&attempt_id=522a5193-1fb9-41fb-aec3-334630e95f47)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8/bin
patching script interpreter paths in /nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8
/nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8...
/nix/store/rb427fxqckjca82aphr3xpjvaghyr4hc-lynis-2.6.8
```
