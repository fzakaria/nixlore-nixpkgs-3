From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyschedule: init at 0.2.17
Date: Mon, 19 Mar 2018 23:35:03 +0000
Message-ID: <37371.rc175618068@nixpkgs.nixlore.dev>
In-Reply-To: <37371.rc175420642@nixpkgs.nixlore.dev>
References: <37371@nixpkgs.nixlore.dev> <37371.rc175420642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37371#discussion_r175618068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschedule/default.nix b/pkgs/development/python-modules/pyschedule/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mlcmz1cm9yixlvh1d1c6c91j48hhcmbxf8cacqqh7dmgi7pmrs9";
> +  };
> +
> +  propagatedBuildInputs = [ pulp ];
> +
> +  doCheck = false;

Or even better, set to `true` :)
