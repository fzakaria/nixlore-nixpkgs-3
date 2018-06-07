From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: use curl with blocking resolver
Date: Thu, 07 Jun 2018 09:00:20 +0000
Message-ID: <41619.c395346965@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619#issuecomment-395346965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41619&attempt_id=59a53e5f-122c-4290-a6fb-8c7a2fd49355)

Attempted: curl, nix

Partial log (click to expand)
```
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/6s7vvjdsrw24mf16rm1mzcz4dycqpj9g-curl-7.60.0-bin
/nix/store/v5sxkc5pcnhjv5fbl161c0d2zc0p2k1b-nix-2.0.4
```
