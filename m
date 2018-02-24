From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix2 on 17.09
Date: Sat, 24 Feb 2018 13:46:48 +0000
Message-ID: <35468.c368229503@nixpkgs.nixlore.dev>
In-Reply-To: <35468@nixpkgs.nixlore.dev>
References: <35468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35468#issuecomment-368229503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35468&attempt_id=a91fcec9-5e2c-4c7a-b5ac-0353b8479f92)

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
/nix/store/ny62xjh4jysdnw0pfpk52d1crvrr92vd-nix-1.11.16
/nix/store/n1zz8cx0c1mv7qdm9bfm29p2xmx50h2f-nix-2.0pre5889_c287d731
```
