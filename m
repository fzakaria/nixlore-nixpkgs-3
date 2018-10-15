From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dopy: refactor move to python-modules
Date: Mon, 15 Oct 2018 19:05:13 +0000
Message-ID: <48164.c429975905@nixpkgs.nixlore.dev>
In-Reply-To: <48164@nixpkgs.nixlore.dev>
References: <48164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48164#issuecomment-429975905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48164&attempt_id=286ddf33-6490-4a9f-8e5c-c966bdd5644f)

Attempted: python2Packages.dopy, python3Packages.dopy

Partial log (click to expand)
```
running build_ext
/nix/store/rd79ml4yd7a4r9hl7jwnxgqiwpym7i86-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages/setuptools/dist.py:398: UserWarning: Normalizing '0.3.7a' to '0.3.7a0'
  normalized_version,

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/46lxdjcbrbivvz9s1xc99xd8isvqsbj4-python2.7-dopy-2016-01-04
/nix/store/w29fygq96phx2a86klbfg3z6fl7h396b-python3.6-dopy-2016-01-04
```
