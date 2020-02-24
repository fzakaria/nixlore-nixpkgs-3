From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 24 Feb 2020 13:16:00 +0000
Message-ID: <79876.rc383257946@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc382996407@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc382996407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r383257946
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    chmod +x build-aux/meson/postinstall.py # patchShebangs requires executable file
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  strictDeps = false;
> +
> +  meta = with lib; {
> +    description = "A free basic image editor, similar to Microsoft Paint, but aiming at the GNOME desktop.";

ok
