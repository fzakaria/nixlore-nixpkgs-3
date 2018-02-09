From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 14:37:06 +0000
Message-ID: <34761.rc167242980@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.c00d76cc2910@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.c00d76cc2910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167242980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "JoshuaRLi";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0mzf5741xp8lgh6q3m041a64wlwwyagf9226rw5aixnd5h1r4cic";
> +  };
> +
> +  # Python 2.x is not supported.
> +  disabled = !isPy3k && !isPyPy;

So, Python 2 isn't supported but PyPy is?
