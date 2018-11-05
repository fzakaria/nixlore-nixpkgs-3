From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 17:42:50 +0000
Message-ID: <49769.rc230845489@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.cef08f162e7d@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.cef08f162e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230845489
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -11,7 +11,7 @@
>  
>  with stdenv.lib;
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    name = "remmina-${version}";

```suggestion
  pname = "remmina";
```
