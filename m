From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-workspace: init at 0.4.1
Date: Thu, 30 Jan 2020 00:01:30 +0000
Message-ID: <77082.rc372697236@nixpkgs.nixlore.dev>
In-Reply-To: <77082.patch.b81d1b178154@nixpkgs.nixlore.dev>
References: <77082@nixpkgs.nixlore.dev> <77082.patch.b81d1b178154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77082#discussion_r372697236
X-GitHub-Login: worldofpeace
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

This expression lacks any proper whitespace, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/granite/default.nix
