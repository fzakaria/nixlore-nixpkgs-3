From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Fri, 25 May 2018 22:09:53 +0000
Message-ID: <41086.rc191019573@nixpkgs.nixlore.dev>
In-Reply-To: <41086.rc191012328@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev> <41086.rc191012328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#discussion_r191019573
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyezminc/default.nix b/pkgs/development/python-modules/pyezminc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> + 
> +  disabled = isPy3k;  # ??
> +  # sort of works but the example programs fail due to unicode issues, etc.
> +
> +  src = fetchFromGitHub {
> +    owner  = "BIC-MNI";
> +    repo   = "pyezminc";
> +    rev    = "b9fc331c5ad296348fa1ac39df8b0e26ed667d85";

done
