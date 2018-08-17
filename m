From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.6 -> 2.6.7
Date: Fri, 17 Aug 2018 05:08:26 +0000
Message-ID: <45188.c413759008@nixpkgs.nixlore.dev>
In-Reply-To: <45188@nixpkgs.nixlore.dev>
References: <45188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45188#issuecomment-413759008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45188&attempt_id=aa1cb155-c874-4be7-926f-9d7c031a3502)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7/bin
patching script interpreter paths in /nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7
/nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7...
/nix/store/x2927yri29cvyidicyxbnvb1ajf7sksr-lynis-2.6.7
```
