From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyschedule: init at 0.2.17
Date: Tue, 20 Mar 2018 12:21:26 +0000
Message-ID: <37371.rc175744905@nixpkgs.nixlore.dev>
In-Reply-To: <37371.patch.24aaff5992dd@nixpkgs.nixlore.dev>
References: <37371@nixpkgs.nixlore.dev> <37371.patch.24aaff5992dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37371#discussion_r175744905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschedule/default.nix b/pkgs/development/python-modules/pyschedule/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0mlcmz1cm9yixlvh1d1c6c91j48hhcmbxf8cacqqh7dmgi7pmrs9";
> +  };
> +
> +  propagatedBuildInputs = [ pulp ];
> +
> +  meta = with lib; {
> +    homepage    = https://github.com/timnon/pyschedule;
> +    description = "resource-constrained scheduling in python";

Capitalize: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
