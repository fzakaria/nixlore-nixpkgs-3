From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyschedule: init at 0.2.17
Date: Mon, 19 Mar 2018 12:43:48 +0000
Message-ID: <37371.rc175420712@nixpkgs.nixlore.dev>
In-Reply-To: <37371.patch.24aaff5992dd@nixpkgs.nixlore.dev>
References: <37371@nixpkgs.nixlore.dev> <37371.patch.24aaff5992dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37371#discussion_r175420712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschedule/default.nix b/pkgs/development/python-modules/pyschedule/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ pulp ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage    = "https://github.com/timnon/pyschedule";
> +    description = "resource-constrained scheduling in python";

capitalize
