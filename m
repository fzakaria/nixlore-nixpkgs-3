From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofimoji: init
Date: Fri, 07 Feb 2020 12:15:35 +0000
Message-ID: <78110.rc376361184@nixpkgs.nixlore.dev>
In-Reply-To: <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
References: <78110@nixpkgs.nixlore.dev> <78110.patch.6c949fd4d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78110#discussion_r376361184
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "f211333bf90006c8742559a273e5eda26cf437ef";
> +    sha256 = "1msx4clnrp9lzp0ap8rsdhhacynhfbi797vpjp93jj62sb08ahnc";
> +  };
> +
> +  dontBuild = true;
> +
> +  buildInputs = [
> +    makeWrapper

This should be in `nativeBuildInputs`
