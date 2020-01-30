From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-workspace: init at 0.4.1
Date: Thu, 30 Jan 2020 00:21:44 +0000
Message-ID: <77082.rc372702928@nixpkgs.nixlore.dev>
In-Reply-To: <77082.rc372697236@nixpkgs.nixlore.dev>
References: <77082@nixpkgs.nixlore.dev> <77082.rc372697236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77082#discussion_r372702928
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-workspace/default.nix b/pkgs/applications/version-management/git-and-tools/git-workspace/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Sync personal and work git repositories from multiple providers";
> +    homepage = src.meta.homepage;
> +    license = with licenses; [ mit ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ misuzu ];
> +  };
> +}

> This expression lacks any proper whitespace, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/granite/default.nix

Will do.
Is there some kind of style guide? [nixfmt](https://nixfmt.serokell.io) says that everything is fine as it is now.
