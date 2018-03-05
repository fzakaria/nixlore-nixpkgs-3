From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix conditional so brotli is used w/2.0 builds, needed for logs!
Date: Mon, 05 Mar 2018 23:44:28 +0000
Message-ID: <36360.c370608250@nixpkgs.nixlore.dev>
In-Reply-To: <36360@nixpkgs.nixlore.dev>
References: <36360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36360#issuecomment-370608250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36360&attempt_id=fa27ef44-bdf7-4645-875a-f8b27437adba)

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
/nix/store/2wbmi3qmbs8nsarnyf9vx6yib6h7h9bn-nix-2.0
```
