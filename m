From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Thu, 25 Oct 2018 01:49:32 +0000
Message-ID: <48959.rc228012621@nixpkgs.nixlore.dev>
In-Reply-To: <48959.rc227758243@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.rc227758243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228012621
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    url = https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui;
> +    rev = "8bcf842";
> +    sha256 = "04p08gzvi068bd3slbnaghajwzp4h5jacib640k5shngqimkl84p";
> +  };
> +
> +  buildInputs = [
> +    pkgconfig
> +    gtk3-x11

I didn't knew it existed - `nix-env -f "<nixpkgs>" -qaP|grep gtk3` doesn't list gtk3, only gtk3-x11. Is there a command that would have listed gtk3?
