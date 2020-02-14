From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Fri, 14 Feb 2020 18:06:20 +0000
Message-ID: <79876.rc379570430@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc379560477@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc379560477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379570430
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Drawing is a free basic image editor, similar to Microsoft Paint, but aiming at the GNOME desktop.";

Right, updated
