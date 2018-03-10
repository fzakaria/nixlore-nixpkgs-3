From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyjson: move to own directory
Date: Sat, 10 Mar 2018 16:03:38 +0000
Message-ID: <36748.c372040807@nixpkgs.nixlore.dev>
In-Reply-To: <36748@nixpkgs.nixlore.dev>
References: <36748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36748#issuecomment-372040807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36748&attempt_id=6fc65066-fd1c-4ea8-9b49-522eeff1aa56)

Partial log (click to expand)
```
test_implementations.test_forced_serialization ... ok
test_implementations.test_forced_deserialization ... ok
test_implementations.test_exceptions ... ok
test_implementations.test_json_loads_unicode ... ok

----------------------------------------------------------------------
Ran 6 tests in 0.043s

OK
/nix/store/c6xv92283rmc6ahafhidxbz3p12qmyfx-python2.7-anyjson-0.3.3
```
