From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhpc: init at 0.3.1
Date: Mon, 26 Dec 2016 11:39:33 +0000
Message-ID: <21363.rc93861834@nixpkgs.nixlore.dev>
In-Reply-To: <21363.rc93750359@nixpkgs.nixlore.dev>
References: <21363@nixpkgs.nixlore.dev> <21363.rc93750359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21363#discussion_r93861834
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hhpc/default.nix b/pkgs/tools/misc/hhpc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ xorg.libX11 pkgconfig ];
> +
> +  installPhase = ''
> +      mkdir -p $out/bin
> +      cp hhpc $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {

sorry, I used unclutter as a base and did not noticed it was missing there, too
