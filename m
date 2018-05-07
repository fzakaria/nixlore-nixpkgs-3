From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldb: 1.1.31 -> 1.3.3
Date: Mon, 07 May 2018 10:00:54 +0000
Message-ID: <40096.c387018516@nixpkgs.nixlore.dev>
In-Reply-To: <40096@nixpkgs.nixlore.dev>
References: <40096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40096#issuecomment-387018516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40096&attempt_id=1d101398-04a0-41a7-be14-e4718ecb5b68)

Attempted: ldb

Partial log (click to expand)
```
Checking for declaration of getpwent_r (as enum)                  : not found
Checking for declaration of getgrent_r                            : not found
Checking for declaration of getgrent_r (as enum)                  : not found
Checking for getgrouplist                                         : ok
Checking for strerror_r                                           : ok
Checking for XSI (rather than GNU) prototype for strerror_r       : ok
Checking for system tdb (>=1.3.15)                                : yes
ERROR: Python module pytdb of version 1.3.15 not found, and bundling disabled
builder for '/nix/store/0bma1qlj44i6rc0xh1hhsnb1c8k10bnf-ldb-1.3.3.drv' failed with exit code 1
error: build of '/nix/store/0bma1qlj44i6rc0xh1hhsnb1c8k10bnf-ldb-1.3.3.drv' failed
```
