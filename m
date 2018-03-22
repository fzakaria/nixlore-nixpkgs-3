From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: cleanup
Date: Thu, 22 Mar 2018 09:49:42 +0000
Message-ID: <37615.c375238027@nixpkgs.nixlore.dev>
In-Reply-To: <37615@nixpkgs.nixlore.dev>
References: <37615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37615#issuecomment-375238027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37615&attempt_id=cbd844d2-604e-4ce2-afb0-6775c8a261ef)

Attempted: python2.pkgs.notebook, python3.pkgs.notebook

Partial log (click to expand)
```
notebook.tests.test_utils.test_url_unescape ... ok
notebook.tests.test_utils.test_is_hidden ... ok
notebook.tests.test_utils.test_is_hidden_win32 ... SKIP: Skipping test: test_is_hidden_win32. This test only runs under Windows

----------------------------------------------------------------------
Ran 253 tests in 225.730s

OK (SKIP=7)
/nix/store/9mknsvj39gr49cbpzqd9m7q1x6fvpi8z-python2.7-notebook-5.4.1
/nix/store/x4nb1b60v81hqpg3377x49nz2kwasbjs-python3.6-notebook-5.4.1
```
