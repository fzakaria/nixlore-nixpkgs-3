From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Thu, 25 Oct 2018 05:03:09 +0000
Message-ID: <48959.rc228035062@nixpkgs.nixlore.dev>
In-Reply-To: <48959.rc228028064@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.rc228028064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228035062
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3
> +    glib
> +    gdbm
> +    gtkspell3
> +
> +    itstool

fixed
