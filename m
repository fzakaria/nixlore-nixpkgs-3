From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spglib:1.10.3.75->1.10.4.1 | Fix failing tests
Date: Thu, 02 Aug 2018 12:11:19 +0000
Message-ID: <44352.c409904715@nixpkgs.nixlore.dev>
In-Reply-To: <44352@nixpkgs.nixlore.dev>
References: <44352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44352#issuecomment-409904715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44352&attempt_id=ed9c1a1f-2da0-41fe-91e1-4d9f00a0bcf0)

Attempted: python36Packages.spglib, python27Packages.spglib

Partial log (click to expand)
```

OK
test_niggli_reduce (test_niggli_delaunay.TestNiggliDelaunay) ... ok

----------------------------------------------------------------------
Ran 18 tests in 31.640s

OK
/nix/store/s2dby7wrp5rkrdq85yb22bf3lpicqc31-python3.6-spglib-1.10.4.1
/nix/store/c00bh4nwlkzagcnz5d77ddqf08abr5kk-python2.7-spglib-1.10.4.1
```
