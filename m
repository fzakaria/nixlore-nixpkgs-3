From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix2 on 17.09
Date: Sat, 24 Feb 2018 13:27:53 +0000
Message-ID: <35468.c368228491@nixpkgs.nixlore.dev>
In-Reply-To: <35468@nixpkgs.nixlore.dev>
References: <35468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35468#issuecomment-368228491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35468&attempt_id=c4b48eb6-a698-4d86-8e23-1c197c18d5b3)

Partial log (click to expand)
```
running test tests/fetchGit.sh... [SKIP]
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
All tests succeeded
/nix/store/8bn6hwb4i7qb77mglv627xqwlz01rwql-nix-1.11.16
/nix/store/5srnd5qynsq4af1z95y14cxlb138qmsj-nix-2.0pre5889_c287d731
```
