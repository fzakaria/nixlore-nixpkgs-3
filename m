From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.svg-path: 2.0b1 -> 2.2
Date: Mon, 19 Mar 2018 22:27:39 +0000
Message-ID: <37391.c374404830@nixpkgs.nixlore.dev>
In-Reply-To: <37391@nixpkgs.nixlore.dev>
References: <37391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37391#issuecomment-374404830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37391&attempt_id=e8f43a52-5a08-46d5-babd-1f7823e9b56e)

Attempted: python2.pkgs.svg-path, python3.pkgs.svg-path

Partial log (click to expand)
```
test_others (svg.path.tests.test_parsing.TestParser) ... ok
test_svg_examples (svg.path.tests.test_parsing.TestParser)
Examples from the SVG spec ... ok

----------------------------------------------------------------------
Ran 26 tests in 22.410s

OK
/nix/store/d6nnqc3lk6061mydglvxr4zl4cm2x153-python2.7-svg.path-2.2
/nix/store/b73sg86bzpmsvivc3z23ila6rvgksbp9-python3.6-svg.path-2.2
```
