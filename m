From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bb, diod, masscan, pdns-recursor and 3 more: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 16:28:40 +0000
Message-ID: <605529.rc5004467158@nixpkgs.nixlore.dev>
In-Reply-To: <605529.patch.fb2ae1756997@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev> <605529.patch.fb2ae1756997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529#discussion_r5004467158
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bb/package.nix b/pkgs/by-name/bb/bb/package.nix
> @@ -36,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
>      libx11
>    ];
>  
> +  configureFlags = [

Why did you have to add these lines? It seems to build and run just fine without.
