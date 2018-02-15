From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre5943_52c777a7 -> pre5947_d26b71fd
Date: Thu, 15 Feb 2018 18:57:58 +0000
Message-ID: <35015.c366026733@nixpkgs.nixlore.dev>
In-Reply-To: <35015@nixpkgs.nixlore.dev>
References: <35015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35015#issuecomment-366026733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35015&attempt_id=fb22cfdc-2d19-499c-b9bf-d88e587419e0)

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
/nix/store/a6xyq71kw1240v99cs69s2v8xyhs297c-nix-2.0pre5947_d26b71fd
```
