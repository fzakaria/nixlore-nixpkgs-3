From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Fri, 18 Dec 2026 13:00:46 +0000
Message-ID: <602816.rc4977700364@nixpkgs.nixlore.dev>
In-Reply-To: <602816.patch.a34b184198fa@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.patch.a34b184198fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4977700364
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218130046.-EMXN5Fj25WSEcerJS72CUVoFlnaS_ogmlAP43CYDjk@z>

> diff --git a/pkgs/by-name/ca/cartes/package.nix b/pkgs/by-name/ca/cartes/package.nix
> @@ -0,0 +1,229 @@
> [...]
> +  meta = {
> +    description = "Web mapping application with transit support";
> +    homepage = "https://cartes.app/";
> +    downloadPage = "https://codeberg.org/cartes/web";
> +    mainProgram = "cartes";
> +    license = lib.licenses.agpl3Plus;
> +    platforms = bun.meta.platforms;
> +    maintainers = with lib.maintainers; [ prince213 ];

Please confirm with @Prince213 is interested in being maintainer.
