From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Sat, 04 Aug 2018 12:26:36 +0000
Message-ID: <44029.rc207707534@nixpkgs.nixlore.dev>
In-Reply-To: <44029.rc207568096@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.rc207568096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207707534
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "128";
> +  
> +  src =
> +    if builtins.isNull releasePath then
> +      throw ''
> +        This nix expression requires that the cplex installer is already
> +        downloaded to your machine. Get it from IBM and override the
> +        releasePath attribute to point to the location of the file.

Done.
