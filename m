From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.6.0 -> 0.6.1
Date: Sun, 09 Sep 2018 14:01:26 +0000
Message-ID: <46386.c419718001@nixpkgs.nixlore.dev>
In-Reply-To: <46386@nixpkgs.nixlore.dev>
References: <46386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46386#issuecomment-419718001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46386&attempt_id=9aa6cd72-45ba-429a-8df6-c785e2cb5d0b)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1
shrinking /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1/bin
patching script interpreter paths in /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1
checking for references to /build in /nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1...
/nix/store/ayq3jags7sb9d597111cbq66j75dcl95-sequeler-0.6.1
```
