From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Sat, 08 Sep 2018 15:36:04 +0000
Message-ID: <45644.rc216133388@nixpkgs.nixlore.dev>
In-Reply-To: <45644.patch.d0ce8834ae3b@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.patch.d0ce8834ae3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r216133388
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
> @@ -16,7 +17,8 @@ buildPythonPackage rec {
>      trezor mnemonic ledgerblue

Is there a reason that these packages aren't in `propagatedBuildInputs`?
