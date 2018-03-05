From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix conditional so brotli is used w/2.0 builds, needed for logs!
Date: Mon, 05 Mar 2018 23:44:16 +0000
Message-ID: <36360.c370608214@nixpkgs.nixlore.dev>
In-Reply-To: <36360@nixpkgs.nixlore.dev>
References: <36360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36360#issuecomment-370608214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36360&attempt_id=5b005c9b-1146-490e-b665-05d0495f59eb)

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
/nix/store/v65fnrq64gjkiijb6bjj8h0dx55f01kf-nix-2.0
```
