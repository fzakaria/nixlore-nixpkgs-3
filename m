From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 15:09:42 +0000
Message-ID: <34761.rc167252200@nixpkgs.nixlore.dev>
In-Reply-To: <34761.rc167243660@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.rc167243660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167252200
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "rw_grim";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
> +  };
> +
> +  # strictly requires 1.6.5 but nix has 1.6.6 only
> +  preConfigure = "sed -i 's/1.6.5/1.6.6/' requirements.txt";

I'm not on bitbucket and I'm not willed to sign up, and I could not find  his mail address. He is @grimmy on github
