From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask_assets: fix tests
Date: Sun, 23 Sep 2018 08:01:58 +0000
Message-ID: <47203.c423799156@nixpkgs.nixlore.dev>
In-Reply-To: <47203@nixpkgs.nixlore.dev>
References: <47203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47203#issuecomment-423799156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47203&attempt_id=20be16c8-49f6-4476-9a4f-c43c788ea282)

Attempted: python27Packages.flask_assets, python36Packages.flask_assets

Partial log (click to expand)
```
Regression test: Passing the environment to the ManageAssets command ... ok
tests.test_script.TestScript.test_parse_templates
Test the --parse-templates option. ... ok

----------------------------------------------------------------------
Ran 29 tests in 1.034s

OK
/nix/store/pcdvpm0q0nfqg4smagqqy18cmj3cafbg-python2.7-Flask-Assets-0.12
/nix/store/m99gq3i2qqx4wqkrf64wp9qavnpza282-python3.6-Flask-Assets-0.12
```
