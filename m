From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs.extend for adding overlays
Date: Thu, 18 Oct 2018 09:47:16 +0000
Message-ID: <47430.rc226239790@nixpkgs.nixlore.dev>
In-Reply-To: <47430.patch.a5c4642ddf03@nixpkgs.nixlore.dev>
References: <47430@nixpkgs.nixlore.dev> <47430.patch.a5c4642ddf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47430#discussion_r226239790
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/overrides.xml b/doc/functions/overrides.xml
> @@ -6,8 +6,16 @@
> [...]
> +  derivation attributes, the results of derivations.
> + </para>
> +
> + <para>
> +  These overriding functions let you focus on one part of Nixpkgs and give you
> +  back the requested variation. This is orthogonal but related to overlays and
> +  the extending functions. Those also let you make modifications but return the
> +  whole package set instead of just what you modified. When used together, the

This paragraph is not cristal clear to me when I read it. I think you meant something along the lines of: "These functions are used to make changes to a single package, while overlays can combine these changes across the entire set of packages of Nixpkgs"

Also, consider adding a link to the overlay section within the documentation.
