From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-big-picture: init at 0.9.0
Date: Fri, 07 Jul 2017 13:49:13 +0000
Message-ID: <27206.rc126150815@nixpkgs.nixlore.dev>
In-Reply-To: <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev> <27206.patch.4ae629dd9191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206#discussion_r126150815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ git graphviz ];
> +
> +  meta = {
> +    description = "Tool for visualization of Git repositories.";
> +    homepage = https://github.com/esc/git-big-picture;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;
> +  };

will you add yourself as maintainer of this package?
