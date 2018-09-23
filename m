From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask_assets: fix tests
Date: Sun, 23 Sep 2018 08:01:50 +0000
Message-ID: <47203.c423799152@nixpkgs.nixlore.dev>
In-Reply-To: <47203@nixpkgs.nixlore.dev>
References: <47203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47203#issuecomment-423799152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47203&attempt_id=af9bfb2c-9a57-4453-b852-d499dd5dbe66)

Attempted: python27Packages.flask_assets, python36Packages.flask_assets

Partial log (click to expand)
```
Regression test: Passing the environment to the ManageAssets command ... ok
tests.test_script.TestScript.test_parse_templates
Test the --parse-templates option. ... ok

----------------------------------------------------------------------
Ran 29 tests in 0.291s

OK
/nix/store/x0faxwgn8i7myrxbjkqnkdh9bkaaccyj-python2.7-Flask-Assets-0.12
/nix/store/c49n45yslg2p1hsa4mcaazfh3wwcf39d-python3.6-Flask-Assets-0.12
```
