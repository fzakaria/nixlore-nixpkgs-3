From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 21:21:45 +0000
Message-ID: <544657.rc5103195940@nixpkgs.nixlore.dev>
In-Reply-To: <544657.rc5102598961@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.rc5102598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5103195940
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

That’s not the point. The point is that you are actively violating our guidelines here, and now you’re even starting to argue with me. What’s that all about?  https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#import-from-derivation
