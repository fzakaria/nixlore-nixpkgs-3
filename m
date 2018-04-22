From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Sun, 22 Apr 2018 22:56:13 +0000
Message-ID: <39285.c383418924@nixpkgs.nixlore.dev>
In-Reply-To: <39285@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#issuecomment-383418924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39285&attempt_id=6240c72d-e5dd-48f8-8f6c-8cb65cfe2480)

Attempted: python2.pkgs.canonicaljson, python3.pkgs.canonicaljson, python2.pkgs.frozendict, python3.pkgs.frozendict

Partial log (click to expand)
```
test_unknown_type (test_canonicaljson.TestCanonicalJson) ... ok

----------------------------------------------------------------------
Ran 4 tests in 0.004s

OK
/nix/store/lx67lwy8i2ivamk5kh06500v4765fl72-python2.7-canonicaljson-1.1.3
/nix/store/bmyryxfia800l6cn6cffgw55p1jswqpb-python3.6-canonicaljson-1.1.3
/nix/store/x4js62xh91bdj94lilbvp461q8s1d9wr-python2.7-frozendict-1.2
/nix/store/xdglhvbffm5zg9hixlimcnjzysqb7m94-python3.6-frozendict-1.2
```
