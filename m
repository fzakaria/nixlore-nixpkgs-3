From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Sun, 18 Aug 2019 00:50:03 +0000
Message-ID: <53637.rc314964510@nixpkgs.nixlore.dev>
In-Reply-To: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r314964510
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, glib, gtk2, gtk3, libpulseaudio, makeWrapper, nspr, nss, pango
> +, udev, xorg
> +}:
> +
> +let
> +  version = "1.6.0";
> +
> +  deps = [

This seems to be unused now.
