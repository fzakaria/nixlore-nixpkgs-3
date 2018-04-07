From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 13:03:25 +0000
Message-ID: <38483.c379467842@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379467842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=f4de79cb-ff11-4eff-aca2-289c0d3dc930)

Attempted: beancount, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```
Regression test: Passing the environment to the ManageAssets command ... ok
tests.test_script.TestScript.test_parse_templates
Test the --parse-templates option. ... ok

----------------------------------------------------------------------
Ran 29 tests in 0.826s

OK
cannot build derivation '/nix/store/d9fldbn282fj7yxq3anfphpkh93barqv-OctoPrint-1.3.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d9fldbn282fj7yxq3anfphpkh93barqv-OctoPrint-1.3.6.drv' failed
```
