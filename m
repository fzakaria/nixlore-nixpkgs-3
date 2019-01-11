From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] culmus: add .otf, .pfa and .afm files
Date: Fri, 11 Jan 2019 10:22:43 +0000
Message-ID: <53638.rc247066327@nixpkgs.nixlore.dev>
In-Reply-To: <53638.rc246736220@nixpkgs.nixlore.dev>
References: <53638@nixpkgs.nixlore.dev> <53638.rc246736220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53638#discussion_r247066327
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/culmus/default.nix b/pkgs/data/fonts/culmus/default.nix
> @@ -3,17 +3,24 @@
>  let
>    version = "0.133";
>  in fetchzip {
> -  name = "culmus-${version}";
> +  name = "culmus-${version}-1";

I can squash everything for the merge in the end.
