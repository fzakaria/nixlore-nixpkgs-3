From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: actually enable structuredAttrs, add pkgConfigModules and test
Date: Sun, 27 Dec 2026 13:11:41 +0000
Message-ID: <607994.rc5066436955@nixpkgs.nixlore.dev>
In-Reply-To: <607994.rc5066368875@nixpkgs.nixlore.dev>
References: <607994@nixpkgs.nixlore.dev> <607994.rc5066368875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607994#discussion_r5066436955
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
> @@ -420,5 +428,11 @@ stdenv.mkDerivation (finalAttrs: {
>        lovesegfault
>        phip1611
>      ];
> +    pkgConfigModules = [

Does this help? https://github.com/NixOS/nixpkgs/pull/607221#issuecomment-8098471173
