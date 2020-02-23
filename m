From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aview: new at 1.3.0rc1-debian4
Date: Sun, 23 Feb 2020 17:33:53 +0000
Message-ID: <77711.rc383023437@nixpkgs.nixlore.dev>
In-Reply-To: <77711.patch.9aec1c70507b@nixpkgs.nixlore.dev>
References: <77711@nixpkgs.nixlore.dev> <77711.patch.9aec1c70507b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77711#discussion_r383023437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/aview/default.nix b/pkgs/applications/graphics/aview/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    aalib ncurses
> +  ];
> +
> +  meta = {
> +    homepage = http://aa-project.sourceforge.net/;
> +    description = "Aview is a high quality ascii-art image(pnm) browser and animation(fli/flc) player.";
> +    license = stdenv.lib.licenses.gpl2;
> +    platforms = [ "x86_64-linux" ];

Are you sure it's not working / building on 32bit Linux ?
