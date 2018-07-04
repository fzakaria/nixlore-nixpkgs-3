From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Wed, 04 Jul 2018 15:21:48 +0000
Message-ID: <43021.c402508364@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-402508364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43021&attempt_id=435f4e6e-8332-49a2-8c97-7fdebf178e59)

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
/nix/store/aprw5brrhkni4ksp4h4rbk7r6azx2356-nix-2.0.4
```
