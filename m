From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Fri, 18 Dec 2026 12:59:28 +0000
Message-ID: <602816.rc4977686920@nixpkgs.nixlore.dev>
In-Reply-To: <602816.patch.5ac1fcbdfde7@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.patch.5ac1fcbdfde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4977686920
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218125928.dDsaZNac1d3lgwg_wLgbPy_0su_fd4EhxzL-lRMVFXQ@z>

> diff --git a/pkgs/by-name/ca/cartes/package.nix b/pkgs/by-name/ca/cartes/package.nix
> @@ -0,0 +1,229 @@
> [...]
> +    description = "Web mapping application with transit support";
> +    homepage = "https://cartes.app/";
> +    downloadPage = "https://codeberg.org/cartes/web";
> +    mainProgram = "cartes";
> +    license = lib.licenses.agpl3Plus;
> +    platforms = bun.meta.platforms;
> +    maintainers = with lib.maintainers; [ prince213 ];
> +    teams = with lib.teams; [ ngi ];

Please add geospatial team as well.
