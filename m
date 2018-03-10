From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sat, 10 Mar 2018 15:17:31 +0000
Message-ID: <36621.rc173624943@nixpkgs.nixlore.dev>
In-Reply-To: <36621.rc173622958@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.rc173622958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r173624943
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      --replace "import problemnotification" "import raphodo.problemnotification"
> +  '';
> +
> +  nativeBuildInputs = [ file intltool ];
> +
> +  buildInputs = [
> +    gobjectIntrospection
> +    (libgudev.overrideAttrs (oldAttrs: rec {

Sure, no problem.
