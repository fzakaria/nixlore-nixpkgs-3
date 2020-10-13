From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 13:12:49 +0000
Message-ID: <70177.rc503938446@nixpkgs.nixlore.dev>
In-Reply-To: <70177.rc503668516@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.rc503668516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r503938446
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    scfbuild
> +  ];
> +
> +  buildPhase = ''
> +    # Bash reimplementation of helpers/export-svg-font.js

> Upstream no longer has helpers/export-svg-font.js

It was [moved](https://github.com/hfg-gmuend/openmoji/commit/3811fc0a9518db8f53453a8e7f341b7bd29dd152) to [`helpers/generate-font-glyphs.js`](https://github.com/hfg-gmuend/openmoji/blob/3811fc0a9518db8f53453a8e7f341b7bd29dd152/helpers/generate-font-glyphs.js).
