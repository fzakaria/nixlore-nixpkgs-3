From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurp: init at 1.0
Date: Fri, 25 Jan 2019 09:01:09 +0000
Message-ID: <54568.rc250908553@nixpkgs.nixlore.dev>
In-Reply-To: <54568.patch.954e9f26c3e3@nixpkgs.nixlore.dev>
References: <54568@nixpkgs.nixlore.dev> <54568.patch.954e9f26c3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54568#discussion_r250908553
X-GitHub-Login: symphorien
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

Is it the right homepage ?
