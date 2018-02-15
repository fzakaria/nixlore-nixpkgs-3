From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre5943_52c777a7 -> pre5947_d26b71fd
Date: Thu, 15 Feb 2018 19:00:03 +0000
Message-ID: <35015.c366027376@nixpkgs.nixlore.dev>
In-Reply-To: <35015@nixpkgs.nixlore.dev>
References: <35015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35015#issuecomment-366027376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35015&attempt_id=30f298c9-0ee6-406e-90a6-553daa83c54b)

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
/nix/store/757w9561ckshc4f9hc03bdclncbpaimb-nix-2.0pre5947_d26b71fd
```
