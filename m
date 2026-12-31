From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Thu, 31 Dec 2026 10:53:24 +0000
Message-ID: <544657.rc5108470159@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102598961@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5108470159
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Because I reviewed your entire pull request? As far as I’m concerned, we can leave the `scroll` package as you’ve structured it for now. To be fair, I hadn’t encountered this specific scenario before. I think your reasoning on this point is valid—I’m always open to being persuaded if the arguments are sound, and in this case, they are. My mistake. Is this an acceptable compromise for the time being?
