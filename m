From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granite: 5.2.1 -> 5.2.2
Date: Thu, 27 Dec 2018 07:09:54 +0000
Message-ID: <52954.rc244094543@nixpkgs.nixlore.dev>
In-Reply-To: <52954.patch.ea331218a01d@nixpkgs.nixlore.dev>
References: <52954@nixpkgs.nixlore.dev> <52954.patch.ea331218a01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52954#discussion_r244094543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/granite/default.nix b/pkgs/development/libraries/granite/default.nix
> @@ -1,38 +1,53 @@
> [...]
>    ];
>  
>    buildInputs = [
>      glib
> -    gnome3.libgee
>      gtk3
> +    hicolor-icon-theme
> +    gnome3.libgee

Can be just `libgee` now.
