From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Fri, 02 Feb 2018 21:20:53 +0000
Message-ID: <34533.c362711078@nixpkgs.nixlore.dev>
In-Reply-To: <34533@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#issuecomment-362711078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34533&attempt_id=none)

Partial log (click to expand)
```
test_plot_by_age (dendropy.test.test_asciitree.AsciiTreeTest) ... ok
test_plot_by_depth (dendropy.test.test_asciitree.AsciiTreeTest) ... ok
test_plot_by_length (dendropy.test.test_asciitree.AsciiTreeTest) ... ok
test_plot_by_level (dendropy.test.test_asciitree.AsciiTreeTest) ... ok

----------------------------------------------------------------------
Ran 829 tests in 2189.740s

OK
error: build of '/nix/store/w7zq8jbpfrk1h845jm0g3slndigqwf7s-python3.6-DendroPy-4.3.0.drv' failed
```
