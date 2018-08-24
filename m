From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: 2.3.1 -> 2.4
Date: Fri, 24 Aug 2018 11:38:50 +0000
Message-ID: <45573.c415733949@nixpkgs.nixlore.dev>
In-Reply-To: <45573@nixpkgs.nixlore.dev>
References: <45573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45573#issuecomment-415733949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45573&attempt_id=2b750275-236c-4561-aa39-4aaddc53a9b2)

Attempted: inadyn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4
shrinking /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4/sbin/inadyn
gzipping man pages under /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4/sbin
patching script interpreter paths in /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4
checking for references to /build in /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4...
moving /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4/sbin/* to /nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4/bin
/nix/store/cqr8v2gdsbr6vnnmc67psdhllibs0pf6-inadyn-2.4
```
