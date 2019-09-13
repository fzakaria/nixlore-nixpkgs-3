From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dyndnsc: init at 0.5.1
Date: Fri, 13 Sep 2019 21:54:53 +0000
Message-ID: <68663.rc324380970@nixpkgs.nixlore.dev>
In-Reply-To: <68663.rc324313033@nixpkgs.nixlore.dev>
References: <68663@nixpkgs.nixlore.dev> <68663.rc324313033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68663#discussion_r324380970
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daemonocle/default.nix b/pkgs/development/python-modules/daemonocle/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ click psutil ];
> +
> +  meta = with lib; {
> +    homepage = "http://github.com/jnrbsn/daemonocle";
> +    description = "A Python library for creating super fancy Unix daemons";
> +    license = license.mit;

Fixed it :+1:
