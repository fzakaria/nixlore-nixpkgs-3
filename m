From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: 0.13.1 -> 0.14.0
Date: Thu, 01 Mar 2018 19:01:16 +0000
Message-ID: <36132.c369694874@nixpkgs.nixlore.dev>
In-Reply-To: <36132@nixpkgs.nixlore.dev>
References: <36132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36132#issuecomment-369694874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36132&attempt_id=157253f5-64ce-45c7-8481-bc746a781ab6)

Partial log (click to expand)
```
test_request (tests.unit.engines.test_seedpeer.TestSeedPeerEngine) ... ok
test_response_raises_attr_error_on_empty_response (tests.unit.engines.test_seedpeer.TestSeedPeerEngine) ... ok
test_response_returns_all_results (tests.unit.engines.test_seedpeer.TestSeedPeerEngine) ... ok
test_response_returns_correct_results (tests.unit.engines.test_seedpeer.TestSeedPeerEngine) ... ok
test_response_returns_empty_list (tests.unit.engines.test_seedpeer.TestSeedPeerEngine) ... ok

----------------------------------------------------------------------
Ran 225 tests in 0.271s

OK
```
