From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix conditional so brotli is used w/2.0 builds, needed for logs!
Date: Mon, 05 Mar 2018 23:38:26 +0000
Message-ID: <36360.c370607005@nixpkgs.nixlore.dev>
In-Reply-To: <36360@nixpkgs.nixlore.dev>
References: <36360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36360#issuecomment-370607005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36360&attempt_id=5e5ad0aa-940a-48ef-9247-3281e8ff8cb3)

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
/nix/store/1s3jpakndgah5ac82xazzzysvv7zr6r4-nix-2.0
```
