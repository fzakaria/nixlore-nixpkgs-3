From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Sun, 29 Mar 2020 20:26:10 +0000
Message-ID: <83336.rc399849032@nixpkgs.nixlore.dev>
In-Reply-To: <83336.rc398943451@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.rc398943451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r399849032
X-GitHub-Login: savannidgerinel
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

Going to guess that was a leftover of some early flailing as I was trying to chase down all of the dependencies, and that I forgot about it.
