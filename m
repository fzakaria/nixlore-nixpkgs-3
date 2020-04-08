From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:32:01 +0000
Message-ID: <84122.rc405223471@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405223471
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -154,18 +165,19 @@ in
>            loadkmap < ${optimizedKeymap}
> 
>            ${optionalString cfg.earlySetup ''
> -            setfont -C /dev/console $extraUtils/share/consolefonts/font.psf
> -          ''}
> +          setfont -C /dev/console $extraUtils/share/consolefonts/font.psf
> +        ''}

should be indented
