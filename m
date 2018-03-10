From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyjson: move to own directory
Date: Sat, 10 Mar 2018 16:04:15 +0000
Message-ID: <36748.c372040867@nixpkgs.nixlore.dev>
In-Reply-To: <36748@nixpkgs.nixlore.dev>
References: <36748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36748#issuecomment-372040867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36748&attempt_id=36a704ab-443b-4120-8c4c-d39b98e28376)

Partial log (click to expand)
```
test_implementations.test_forced_serialization ... ok
test_implementations.test_forced_deserialization ... ok
test_implementations.test_exceptions ... ok
test_implementations.test_json_loads_unicode ... ok

----------------------------------------------------------------------
Ran 6 tests in 0.010s

OK
/nix/store/r4d49lja25rmackmi1xklxhhbp4iks6d-python2.7-anyjson-0.3.3
```
