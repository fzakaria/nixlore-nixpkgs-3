From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: Rename emacsVersion attribute to version
Date: Fri, 13 Dec 2019 20:44:35 +0000
Message-ID: <75618.rc357825480@nixpkgs.nixlore.dev>
In-Reply-To: <75618.rc357824064@nixpkgs.nixlore.dev>
References: <75618@nixpkgs.nixlore.dev> <75618.rc357824064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75618#discussion_r357825480
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -4,10 +4,10 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  emacsVersion = "26.3";
> -  emacsName = "emacs-${emacsVersion}";
> +  version = "26.3";

Ah, right. Then make a custom `name` attribute :) Though do rename `emacsName`to `pname`.
