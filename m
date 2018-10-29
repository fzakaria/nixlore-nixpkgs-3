From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sh: 1.11 -> 1.12.14
Date: Mon, 29 Oct 2018 13:06:56 +0000
Message-ID: <48892.c433902667@nixpkgs.nixlore.dev>
In-Reply-To: <48892@nixpkgs.nixlore.dev>
References: <48892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48892#issuecomment-433902667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48892&attempt_id=e46b8586-bdc1-4c89-b24c-25bb020c0390)

Attempted: python2.pkgs.sh, python3.pkgs.sh

Partial log (click to expand)
```
test_chunk_buffered (test.StreamBuffererTests) ... ok
test_newline_buffered (test.StreamBuffererTests) ... ok
test_unbuffered (test.StreamBuffererTests) ... ok

----------------------------------------------------------------------
Ran 156 tests in 62.206s

OK (skipped=2)
/nix/store/y3x907vyy31rckcnbrjdbdk93249x9p1-python2.7-sh-1.12.14
/nix/store/051rnspbsyzxn0q6rkzb96xmn82mr0n6-python3.6-sh-1.12.14
```
