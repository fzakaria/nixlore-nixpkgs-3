From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Mon, 12 Feb 2018 13:41:12 +0000
Message-ID: <34886.rc167557937@nixpkgs.nixlore.dev>
In-Reply-To: <34886.patch.f12f058a85b8@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev> <34886.patch.f12f058a85b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r167557937
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/morty/default.nix b/pkgs/servers/web-apps/morty/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      * Rewrites HTML/CSS external references to locals
> +      * JavaScript blocking
> +      * No Cookies forwarded
> +      * No Referrers
> +      * No Caching/Etag
> +      * Supports GET/POST forms and IFrames
> +      * Optional HMAC URL verifier key to prevent service abuse
> +   ";

Please use `''` instead of `"` (use two single quotes instead of one double-quote) on long text blocks. Also, move the first line of the text to its own line. Finally, the `maintainer` line should be `maintainers`.
