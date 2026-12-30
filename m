From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 20:14:24 +0000
Message-ID: <544657.rc5102598961@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.e09f931810eb@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.e09f931810eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5102598961
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230201424.2ieW-JXnXX95mXNZipK5KuhFvgc42FsBwsGUscr4qRE@z>

> diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    enableXWayland
> +    dbusSupport
> +    ;
> +}).overrideAttrs
> +  {
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +  }

Dude... No, you’re going to do that again, properly this time.
