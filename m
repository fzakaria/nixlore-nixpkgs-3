From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easystroke: init at 0.6.0-9-gf7c1614
Date: Wed, 21 Mar 2018 05:34:04 +0000
Message-ID: <37353.rc175987600@nixpkgs.nixlore.dev>
In-Reply-To: <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
References: <37353@nixpkgs.nixlore.dev> <37353.patch.720d8a488f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37353#discussion_r175987600
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [ boost dbus_glib gnome3.gtkmm xorg.libXtst xorg.inputproto 
> +    xorg.xorgserver intltool libsigcxx gnome3.defaultIconTheme
> +  ]; 
> +
> +  enableParallelBuild = true; 
> +
> +  patches = [ 
> +    (fetchpatch {

Can you explain why those patches are required? Did you attempt to submit them to upstream if they are an essential part of the package?
