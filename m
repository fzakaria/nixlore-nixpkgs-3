From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: use curl with c-ares resolver
Date: Thu, 07 Jun 2018 01:35:07 +0000
Message-ID: <41609.c395264650@nixpkgs.nixlore.dev>
In-Reply-To: <41609@nixpkgs.nixlore.dev>
References: <41609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41609#issuecomment-395264650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41609&attempt_id=dacf0281-7bb2-4623-b5c9-2df9364300bb)

Attempted: nix

Partial log (click to expand)
```
running test tests/fetchGit.sh... [SKIP]
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/6xpa5j1l0wwpwryky8agd4fnwv0n699h-nix-2.0.4
```
