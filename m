From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-remote: move from python-packages to /neovim/neovim-remote.
Date: Fri, 10 Feb 2017 16:46:44 +0000
Message-ID: <22417.rc100574493@nixpkgs.nixlore.dev>
In-Reply-To: <22417.patch.ee4f73263336@nixpkgs.nixlore.dev>
References: <22417@nixpkgs.nixlore.dev> <22417.patch.ee4f73263336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22417#discussion_r100574493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-remote.nix b/pkgs/applications/editors/neovim/neovim-remote.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ pythonPackages.neovim ];
> +
> +  meta = {
> +    description = "A tool that helps controlling nvim processes from a terminal";
> +    homepage = https://github.com/mhinz/neovim-remote/;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edanaher ];

need to add yourself here as well
https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix
