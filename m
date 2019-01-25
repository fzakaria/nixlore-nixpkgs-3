From: "buffet" <buffet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurp: init at 1.0
Date: Fri, 25 Jan 2019 09:07:46 +0000
Message-ID: <54568.rc250910341@nixpkgs.nixlore.dev>
In-Reply-To: <54568.rc250908553@nixpkgs.nixlore.dev>
References: <54568@nixpkgs.nixlore.dev> <54568.rc250908553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54568#discussion_r250910341
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/slurp/default.nix b/pkgs/tools/misc/slurp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cairo
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Grab images from a Wayland compositor";
> +    homepage = https://github.com/emersion/grim;

No, it's not. Eventually there will be the day, when I make a PR without at least 2 errors in it.
