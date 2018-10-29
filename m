From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sh: 1.11 -> 1.12.14
Date: Mon, 29 Oct 2018 13:05:58 +0000
Message-ID: <48892.c433902395@nixpkgs.nixlore.dev>
In-Reply-To: <48892@nixpkgs.nixlore.dev>
References: <48892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48892#issuecomment-433902395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48892&attempt_id=f049c417-eaa7-4f4b-a34d-80aa32e73de9)

Attempted: python2.pkgs.sh, python3.pkgs.sh

Partial log (click to expand)
```
test_chunk_buffered (test.StreamBuffererTests) ... ok
test_newline_buffered (test.StreamBuffererTests) ... ok
test_unbuffered (test.StreamBuffererTests) ... ok

----------------------------------------------------------------------
Ran 156 tests in 51.859s

OK (skipped=2)
/nix/store/7gf2vp1ldjbx7wypzgmb5nf521k36vdv-python2.7-sh-1.12.14
/nix/store/5qzzgxphwpgbh9l7gqwv20b2yi5g6rcy-python3.6-sh-1.12.14
```
