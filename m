From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: init at 1.3.1
Date: Wed, 09 Oct 2019 08:12:47 +0000
Message-ID: <70784.rc332880886@nixpkgs.nixlore.dev>
In-Reply-To: <70784.patch.226207d7b194@nixpkgs.nixlore.dev>
References: <70784@nixpkgs.nixlore.dev> <70784.patch.226207d7b194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70784#discussion_r332880886
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # incompatible with wrapGAppsHook
> +  strictDeps = false;
> +
> +  doCheck = false; # no tests
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Merge or split pdf documents and rotate, crop and rearrange their pages using an interactive and intuitive graphical interface";

Might be too long but it's probably fine
