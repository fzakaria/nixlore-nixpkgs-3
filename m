From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Thu, 14 Jun 2018 20:32:24 +0000
Message-ID: <42036.c397428951@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-397428951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=7fb2a948-dd79-4796-87ac-d4f4d07763ea)

Attempted: c-blosc

Partial log (click to expand)
```
-- Installing: /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3/lib/libblosc.so
-- Installing: /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3/lib/libblosc.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3
shrinking /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3/lib/libblosc.so.1.14.3
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3/lib
patching script interpreter paths in /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3
checking for references to /build in /nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3...
/nix/store/b83mqicbd21q8wm22qgp4jzm7cg90avw-c-blosc-1.14.3
```
