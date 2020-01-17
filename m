From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Fri, 17 Jan 2020 01:16:39 +0000
Message-ID: <77761.rc367728779@nixpkgs.nixlore.dev>
In-Reply-To: <77761.rc367532111@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev> <77761.rc367532111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#discussion_r367728779
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,82 +1,37 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "synergy";
> -  version = "1.8.8";
> +  version = "1.11.0";
>  
> +  # FIXME: tags for versions usually begin with a v, however 1.11.0 is
> +  # missing this v, so temporarily remove it, however if they readd it
> +  # make sure to readd it here accordingly

Yeah, that's fair. Marking this down isn't particularly important as it will be obvious if this changes when updating the package next.
