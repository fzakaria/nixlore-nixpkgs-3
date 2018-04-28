From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:46:09 +0000
Message-ID: <39660.c385201104@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#issuecomment-385201104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39660&attempt_id=2bfaef33-0a65-4905-961a-ab502349cda5)

Attempted: python2.pkgs.patsy, python3.pkgs.patsy

Partial log (click to expand)
```
patsy.test_state.test_Center ... ok
patsy.test_state.test_stateful_transform_wrapper ... ok
patsy.test_state.test_Standardize ... ok

----------------------------------------------------------------------
Ran 39 tests in 288.422s

OK
/nix/store/jm12dwf2c6qlk80w8xnfwnp0gw136h6w-python2.7-patsy-0.5.0
/nix/store/bdqklw1sv1rvisahhx5gb5dn7l8c7cs7-python3.6-patsy-0.5.0
```
