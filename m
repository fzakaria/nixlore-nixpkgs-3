From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: cleanup
Date: Thu, 22 Mar 2018 09:47:18 +0000
Message-ID: <37615.c375237315@nixpkgs.nixlore.dev>
In-Reply-To: <37615@nixpkgs.nixlore.dev>
References: <37615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37615#issuecomment-375237315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37615&attempt_id=20ca675d-521b-470d-be00-c4f3afc2132e)

Attempted: python2.pkgs.notebook, python3.pkgs.notebook

Partial log (click to expand)
```
notebook.tests.test_utils.test_url_unescape ... ok
notebook.tests.test_utils.test_is_hidden ... ok
notebook.tests.test_utils.test_is_hidden_win32 ... SKIP: Skipping test: test_is_hidden_win32. This test only runs under Windows

----------------------------------------------------------------------
Ran 253 tests in 43.991s

OK (SKIP=7)
/nix/store/s6asrspp3x0qgcqhq96fdbbdh0qk2395-python2.7-notebook-5.4.1
/nix/store/mk8z292fn7lg2lq7vqzzwfq1rvhiqi7w-python3.6-notebook-5.4.1
```
