From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pytaglib: init at 1.4.3
Date: Thu, 26 Apr 2018 07:52:48 +0000
Message-ID: <39498.rc184298725@nixpkgs.nixlore.dev>
In-Reply-To: <39498.rc184212941@nixpkgs.nixlore.dev>
References: <39498@nixpkgs.nixlore.dev> <39498.rc184212941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39498#discussion_r184298725
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  buildInputs = [ taglib cython ];
> +
> +  meta = {
> +    homepage = https://github.com/supermihi/pytaglib;
> +    description = "Python 2.x/3.x bindings for the Taglib audio metadata library";
> +    license = lib.licenses.gpl3;

OK, I can be a maintainer then. I’ll add myself in this PR later today.
