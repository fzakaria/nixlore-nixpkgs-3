From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywick: init at 0.5.6
Date: Fri, 14 Feb 2020 22:20:46 +0000
Message-ID: <78733.rc379670965@nixpkgs.nixlore.dev>
In-Reply-To: <78733.rc379276670@nixpkgs.nixlore.dev>
References: <78733@nixpkgs.nixlore.dev> <78733.rc379276670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78733#discussion_r379670965
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, tqdm
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname   = "pywick";
> +  version = "0.5.6";
> +

i was looking at the other package.

Generally disabled is immediately below, I consider this related to the version information usually, so it makes sense for me to have it adjacent to it. But since you're the maintainer, I'm fine with some flexibility
