From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Fri, 27 Feb 2026 06:57:29 +0000
Message-ID: <494341.rc2862855830@nixpkgs.nixlore.dev>
In-Reply-To: <494341.patch.cf8b17bc68c8@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev> <494341.patch.cf8b17bc68c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#discussion_r2862855830
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260227065729.aaz29xXzKO7vB91elURz7D2Hxya-fjHOYlK6IjnOy3Y@z>

> diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
> @@ -134,11 +134,10 @@ buildGo126Module (finalAttrs: {
>        runHook preInstall
>  
>        mkdir -p $out/share/seanime-denshi
> -      cp -r dist/linux-unpacked/{locales,resources{,.pak}} $out/share/seanime-denshi

My bad, forgot to change this.
