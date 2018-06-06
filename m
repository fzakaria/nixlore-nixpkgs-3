From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutemaze: 1.2.2 -> 1.2.3
Date: Wed, 06 Jun 2018 12:49:06 +0000
Message-ID: <41572.c395056434@nixpkgs.nixlore.dev>
In-Reply-To: <41572@nixpkgs.nixlore.dev>
References: <41572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41572#issuecomment-395056434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41572&attempt_id=a8fff120-46b4-4dce-b7fe-b82c533434ba)

Attempted: cutemaze

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3
shrinking /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3/bin/cutemaze
gzipping man pages under /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3/bin
patching script interpreter paths in /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3
checking for references to /build in /nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/sqmwkpsp62yarxbxil0xwl6c7434bhns-cutemaze-1.2.3
```
