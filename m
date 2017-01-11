From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Wed, 11 Jan 2017 12:40:05 +0000
Message-ID: <21801.rc95570615@nixpkgs.nixlore.dev>
In-Reply-To: <21801.rc95563565@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev> <21801.rc95563565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#discussion_r95570615
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "044l5s1w2g5krngr1v4lfxv7smh6wzy9zrabnihnpf1bsg6q73nb";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake gcc pkgconfig freetype expat gperf
> +    libX11 libXcursor libXxf86vm libXi
> +  ];
> +  buildInputs = [ ];

fixed
