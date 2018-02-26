From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Mon, 26 Feb 2018 11:40:06 +0000
Message-ID: <35569.rc170565302@nixpkgs.nixlore.dev>
In-Reply-To: <35569.rc170564717@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.rc170564717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170565302
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20817,4 +20817,6 @@ with pkgs;
>    safeDiscardStringContext = callPackage ../build-support/safe-discard-string-context.nix { };
>  
>    simplehttp2server = callPackage ../servers/simplehttp2server { };
> +
> +  diceware = callPackage ../tools/security/diceware { };

Sure, but can I ask why? So that I don't make the same mistake in the future :)

I mean, what's the difference?
