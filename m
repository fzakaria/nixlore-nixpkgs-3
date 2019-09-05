From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Thu, 05 Sep 2019 12:12:31 +0000
Message-ID: <68097.rc321223165@nixpkgs.nixlore.dev>
In-Reply-To: <68097.rc321057982@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.rc321057982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r321223165
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "2.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "63784e5ebb4193e9d7f2637d9c9cbe08ff7a25325d86e0c21d77cb613cc1ec4c";
> +  };
> +
> +  propagatedBuildInputs = [requests ];

Done.
