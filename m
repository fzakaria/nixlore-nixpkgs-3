From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsync: init at 1.2.6
Date: Sat, 15 Jun 2019 17:20:46 +0000
Message-ID: <63164.rc294053886@nixpkgs.nixlore.dev>
In-Reply-To: <63164.rc294050756@nixpkgs.nixlore.dev>
References: <63164@nixpkgs.nixlore.dev> <63164.rc294050756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63164#discussion_r294053886
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grsync/default.nix b/pkgs/applications/misc/grsync/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [
> +    dee
> +    gtk2
> +    intltool
> +    libdbusmenu-gtk2
> +    libunity
> +    pkg-config

Fixed
