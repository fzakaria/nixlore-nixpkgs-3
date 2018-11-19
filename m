From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmodern: 2.004.4 -> 2.004.5
Date: Mon, 19 Nov 2018 11:31:38 +0000
Message-ID: <50709.c439862864@nixpkgs.nixlore.dev>
In-Reply-To: <50709@nixpkgs.nixlore.dev>
References: <50709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50709#issuecomment-439862864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50709&attempt_id=2f463b81-d76f-4d35-8ee5-1a72e333e703)

Attempted: lmodern

Partial log (click to expand)
```
lmodern-2.004.5/tex/latex/lm/t5lmr.fd
lmodern-2.004.5/tex/latex/lm/il2lmtt.fd
lmodern-2.004.5/tex/latex/lm/qxlmr.fd
lmodern-2.004.5/tex/latex/lm/t5lmtt.fd
lmodern-2.004.5/tex/latex/lm/l7xlmss.fd
lmodern-2.004.5/tex/latex/lm/ot4lmvtt.fd
lmodern-2.004.5/tex/latex/lm/ly1lmss.fd
lmodern-2.004.5/tex/latex/lm/qxlmdh.fd
fixed-output derivation produced path '/nix/store/h7sfsqlprh92d3wzqqd2s2yxsvxjqx1d-lmodern-2.004.5' with sha256 hash '11f10qnp8a435lhh19zc2znlf9q4isynmvjmvr63g5n5fhvhc192' instead of the expected hash '0f3nszrvs1nqyhsvjgrnnlam72sz741fyggg9261n9slrkql1jja'
error: build of '/nix/store/1jp6i4nzfs37wf58xwlc68z024h0sznm-lmodern-2.004.5.drv' failed
```
