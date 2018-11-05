From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 17:42:13 +0000
Message-ID: <49769.rc230845282@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.43192446d928@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.43192446d928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230845282
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl, xorg, xlibsWrapper }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.2.sakura.5";
> -  vname = "1.2.5";
> -  name = "oneko-${vname}";
> +  vname = "1.2.sakura.5";

```suggestion
  version_name = "1.2.sakura.5";
```
