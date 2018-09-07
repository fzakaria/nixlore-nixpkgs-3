From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: 0.8.1 -> 0.9.0
Date: Fri, 07 Sep 2018 06:38:03 +0000
Message-ID: <46191.c419338486@nixpkgs.nixlore.dev>
In-Reply-To: <46191@nixpkgs.nixlore.dev>
References: <46191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46191#issuecomment-419338486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46191&attempt_id=2357914d-d224-4568-9b50-2afdfb63fd93)

Attempted: python36Packages.locustio, python27Packages.locustio

Partial log (click to expand)
```
test_stats (locust.test.test_web.TestWebUI) ... ok
test_stats_cache (locust.test.test_web.TestWebUI) ... ok
test_stats_no_data (locust.test.test_web.TestWebUI) ... ok

----------------------------------------------------------------------
Ran 103 tests in 8.018s

OK
/nix/store/y9kns3dsb13lglm7r490cp3qdpl3blk5-python3.6-locustio-0.9.0
/nix/store/qnvmkh6g4r7g9pwarphg6c7sfnirkpxb-python2.7-locustio-0.9.0
```
