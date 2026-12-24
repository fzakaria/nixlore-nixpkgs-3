From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redland: update callers to librdf_redland, add alias in haskell common configuration
Date: Thu, 24 Dec 2026 18:45:28 +0000
Message-ID: <606384.rc5049290581@nixpkgs.nixlore.dev>
In-Reply-To: <606384.rc5048375151@nixpkgs.nixlore.dev>
References: <606384@nixpkgs.nixlore.dev> <606384.rc5048375151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384#discussion_r5049290581
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224184528.y3w59N1jFTeW31Q6LnHpS1vcJbM7gnKQ-Zy2Gucygc8@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2511,6 +2511,7 @@ mapAliases {
>    recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
>    recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
>    redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
> +  redland = librdf_redland; # Added 2018-04-25

I certainly did not mean to introduce even more aliases.
