From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] matrix-synapse: 0.27.2 -> 0.27.4
Date: Fri, 20 Apr 2018 23:52:21 +0000
Message-ID: <39285.rc183190975@nixpkgs.nixlore.dev>
In-Reply-To: <39285.patch.2749531e0f1a@nixpkgs.nixlore.dev>
References: <39285@nixpkgs.nixlore.dev> <39285.patch.2749531e0f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39285#discussion_r183190975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2558,11 +2558,11 @@ in {
>    fritzconnection = callPackage ../development/python-modules/fritzconnection { };
>  
>    frozendict = buildPythonPackage rec {
> -    name = "frozendict-0.5";
> +    name = "frozendict-1.2";
>  
>      src = pkgs.fetchurl {

Please use `fetchPypi` instead.
