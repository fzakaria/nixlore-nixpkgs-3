From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [18.03] firefox-{esr,} 60
Date: Sat, 12 May 2018 09:18:39 +0000
Message-ID: <40396.c388542206@nixpkgs.nixlore.dev>
In-Reply-To: <40396@nixpkgs.nixlore.dev>
References: <40396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40396#issuecomment-388542206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40396&attempt_id=5b6e97f6-aec6-42ac-80f4-c53d08be76b8)

Attempted: nspr, nss, sqlite

Partial log (click to expand)
```
patching file nss/lib/ckfw/pem/psession.c
patching file nss/lib/ckfw/pem/pslot.c
patching file nss/lib/ckfw/pem/ptoken.c
patching file nss/lib/ckfw/pem/rsawrapr.c
patching file nss/lib/ckfw/pem/util.c
patching file lib/freebl/Makefile
Hunk #1 FAILED at 522.
1 out of 1 hunk FAILED -- saving rejects to file lib/freebl/Makefile.rej
builder for '/nix/store/9cr4lvh279n0di44wcryy24rbg6bqcaq-nss-3.36.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/9cr4lvh279n0di44wcryy24rbg6bqcaq-nss-3.36.1.drv' failed
```
