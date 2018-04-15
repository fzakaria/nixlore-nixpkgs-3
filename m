From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.35 -> 3.36.1
Date: Sun, 15 Apr 2018 23:07:47 +0000
Message-ID: <38974.c381445526@nixpkgs.nixlore.dev>
In-Reply-To: <38974@nixpkgs.nixlore.dev>
References: <38974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38974#issuecomment-381445526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38974&attempt_id=19b6e364-0c68-4747-bdad-29c84a80ca81)

Attempted: nss, nspr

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
builder for '/nix/store/gmd33mwrr9mw67ymaazn6gw5dxciiwzd-nss-3.36.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/gmd33mwrr9mw67ymaazn6gw5dxciiwzd-nss-3.36.1.drv' failed
```
