From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] spice-up: 1.7.0 -> 1.8.0
Date: Tue, 05 Mar 2019 21:44:41 +0000
Message-ID: <56912.rc262703178@nixpkgs.nixlore.dev>
In-Reply-To: <56912@nixpkgs.nixlore.dev>
References: <56912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56912#discussion_r262703178
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/default.nix b/pkgs/applications/office/spice-up/default.nix
> @@ -1,38 +1,32 @@
> [...]
>    };
>  
> -  USER = "nix-build-user";
> +  USER = "pbuilder";
>  
>    nativeBuildInputs = [
>      cmake
> -    gettext

probably still should have `gettext`.
