From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sat, 11 Jul 2020 22:39:34 +0000
Message-ID: <81116.rc453242168@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r453242168
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swappy/default.nix b/pkgs/applications/misc/swappy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  mesonFlags = [
> +    # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/jtheoof/swappy";
> +    description = "A Wayland native snapshot editing tool, inspired by Snappy on macOS ";

maybe remove the whitespace at the end
