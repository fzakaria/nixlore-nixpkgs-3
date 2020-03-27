From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Fri, 27 Mar 2020 18:17:50 +0000
Message-ID: <83336.rc399456304@nixpkgs.nixlore.dev>
In-Reply-To: <83336.rc398943451@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.rc398943451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r399456304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    atk
> +    gnome2.pango
> +    cairo
> +    glib
> +    gdk_pixbuf
> +    gtkd

gtdk is `D binding and OO wrapper for GTK` https://dlang.org/. Isn't this all in rust?
