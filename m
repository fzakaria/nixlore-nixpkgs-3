From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: use curl with c-ares resolver
Date: Thu, 07 Jun 2018 01:32:48 +0000
Message-ID: <41609.c395264371@nixpkgs.nixlore.dev>
In-Reply-To: <41609@nixpkgs.nixlore.dev>
References: <41609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41609#issuecomment-395264371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41609&attempt_id=07871579-63d9-4cb1-8cf5-7ce11d1dfaa1)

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
/nix/store/45m9fdwbnxzdbxgmk5pd6a7d9lwxkk8k-nix-2.0.4
```
