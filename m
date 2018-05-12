From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sat, 12 May 2018 11:01:44 +0000
Message-ID: <40006.c388547321@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-388547321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40006&attempt_id=beaea73b-11a3-4fda-b5e3-c36c99ce3b51)

Attempted: nss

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
builder for '/nix/store/c874ky3pm7ymyb4v7wc7n6708jkan2mv-nss-3.36.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/c874ky3pm7ymyb4v7wc7n6708jkan2mv-nss-3.36.1.drv' failed
```
