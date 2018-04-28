From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:42:35 +0000
Message-ID: <39660.c385200912@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#issuecomment-385200912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39660&attempt_id=9c9c911e-72fa-404c-aa89-dcf17fb5a6b3)

Attempted: python2.pkgs.patsy, python3.pkgs.patsy

Partial log (click to expand)
```
patsy.test_state.test_Center ... ok
patsy.test_state.test_stateful_transform_wrapper ... ok
patsy.test_state.test_Standardize ... ok

----------------------------------------------------------------------
Ran 39 tests in 33.753s

OK
/nix/store/x6r0qj5rscq34c376n7hdf1yx57v6ii9-python2.7-patsy-0.5.0
/nix/store/yrvb6iqlk8n8kjc6pc4hdybhmmcz2prc-python3.6-patsy-0.5.0
```
