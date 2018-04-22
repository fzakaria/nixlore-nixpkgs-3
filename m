From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Sun, 22 Apr 2018 22:55:47 +0000
Message-ID: <39285.c383418898@nixpkgs.nixlore.dev>
In-Reply-To: <39285@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#issuecomment-383418898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39285&attempt_id=e6309538-921a-4716-be02-8571a000fd47)

Attempted: python2.pkgs.canonicaljson, python3.pkgs.canonicaljson, python2.pkgs.frozendict, python3.pkgs.frozendict

Partial log (click to expand)
```
test_unknown_type (test_canonicaljson.TestCanonicalJson) ... ok

----------------------------------------------------------------------
Ran 4 tests in 0.001s

OK
/nix/store/j4wipqc9h77ns863zz67f862jfc5xbjf-python2.7-canonicaljson-1.1.3
/nix/store/71j1j82jl9ha1a9p7ybdx0bnih8vy4r6-python3.6-canonicaljson-1.1.3
/nix/store/2k32rvqvz4b63jw2qrlykfa8bk4b98v0-python2.7-frozendict-1.2
/nix/store/n3wprjgkk9j8d4i8mjlhvzzv8bmyn9ic-python3.6-frozendict-1.2
```
