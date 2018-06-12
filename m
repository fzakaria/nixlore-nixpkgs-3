From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.spglib: init at 1.10.3.65
Date: Tue, 12 Jun 2018 04:58:18 +0000
Message-ID: <41862.c396465848@nixpkgs.nixlore.dev>
In-Reply-To: <41862@nixpkgs.nixlore.dev>
References: <41862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41862#issuecomment-396465848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41862&attempt_id=16597688-61eb-43b6-88d1-e331c2457845)

Attempted: python2.pkgs.spglib, python3.pkgs.spglib

Partial log (click to expand)
```
test_standardize_cell (test_spglib.TestSpglib) ... ok
test_standardize_cell_from_primitive (test_spglib.TestSpglib) ... ok
test_standardize_cell_to_primitive (test_spglib.TestSpglib) ... ok

----------------------------------------------------------------------
Ran 18 tests in 45.407s

OK
/nix/store/z0hf34i4426qaha6j0pk18czl7ld783x-python2.7-spglib-1.10.3.65
/nix/store/a9bzwj44rzb5ybmpzmr3ym2lygly83wk-python3.6-spglib-1.10.3.65
```
