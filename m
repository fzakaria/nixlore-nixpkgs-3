From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask_assets: fix tests
Date: Sun, 23 Sep 2018 08:01:28 +0000
Message-ID: <47203.c423799134@nixpkgs.nixlore.dev>
In-Reply-To: <47203@nixpkgs.nixlore.dev>
References: <47203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47203#issuecomment-423799134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47203&attempt_id=c2622641-8e59-4075-8f0d-01040e11b62a)

Attempted: python27Packages.flask_assets, python36Packages.flask_assets

Partial log (click to expand)
```
Regression test: Passing the environment to the ManageAssets command ... ok
tests.test_script.TestScript.test_parse_templates
Test the --parse-templates option. ... ok

----------------------------------------------------------------------
Ran 29 tests in 1.412s

OK
/nix/store/c8qi5ym0h81a98gn0h419flgz6l6l2n4-python2.7-Flask-Assets-0.12
/nix/store/rlzw8j1lb2j1j558582hwi5y44xkahi6-python3.6-Flask-Assets-0.12
```
