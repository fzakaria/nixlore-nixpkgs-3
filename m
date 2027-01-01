From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick{_light,Big}: migrate lowPrio wrappers to by-name
Date: Fri, 01 Jan 2027 22:40:16 +0000
Message-ID: <610225.rc5119288400@nixpkgs.nixlore.dev>
In-Reply-To: <610225.patch.a052c571a052@nixpkgs.nixlore.dev>
References: <610225@nixpkgs.nixlore.dev> <610225.patch.a052c571a052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610225#discussion_r5119288400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -9,7 +9,7 @@
>    gettext,
>    python3Packages,
>    ghostscript_headless,
> -  imagemagickBig,
> +  imagemagick,

Separate commit for this. Also, what's the rationale?
