From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyjson: move to own directory
Date: Sat, 10 Mar 2018 16:04:00 +0000
Message-ID: <36748.c372040838@nixpkgs.nixlore.dev>
In-Reply-To: <36748@nixpkgs.nixlore.dev>
References: <36748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36748#issuecomment-372040838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36748&attempt_id=69bf0425-1ca3-4145-b2c7-14f952016bad)

Partial log (click to expand)
```
test_implementations.test_forced_serialization ... ok
test_implementations.test_forced_deserialization ... ok
test_implementations.test_exceptions ... ok
test_implementations.test_json_loads_unicode ... ok

----------------------------------------------------------------------
Ran 6 tests in 0.012s

OK
/nix/store/f2gy8r1kxx399c5hx7lfp8ydv9mh35j1-python2.7-anyjson-0.3.3
```
