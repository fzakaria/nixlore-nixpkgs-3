From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.11 -> 1.13
Date: Fri, 26 Oct 2018 10:24:20 +0000
Message-ID: <48920.c433362759@nixpkgs.nixlore.dev>
In-Reply-To: <48920@nixpkgs.nixlore.dev>
References: <48920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48920#issuecomment-433362759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48920&attempt_id=72bb50c5-2067-4a17-9015-a10327d7367e)

Attempted: cloud-sql-proxy

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin
shrinking /nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin/bin/cloud_sql_proxy
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin/bin
patching script interpreter paths in /nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin
checking for references to /build in /nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/mb5sdqg01vqfrw0lqg90phcj4bn6yx9h-cloud-sql-proxy-1.13-bin
```
