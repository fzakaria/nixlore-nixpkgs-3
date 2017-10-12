From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Thu, 12 Oct 2017 17:14:19 +0000
Message-ID: <30352.rc144353239@nixpkgs.nixlore.dev>
In-Reply-To: <30352.patch.2b77d471eeb9@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.patch.2b77d471eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r144353239
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -1,20 +1,22 @@
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/libhttpseverywhere/${major}/libhttpseverywhere-${version}.tar.xz";
> -    sha256 = "07sgcw285rl9wqr5k7srs3fj7fhgrrw6w780jx8wy8jw2bfwlvj2";
> +    sha256 = "0pwnh5mbbcb9hpx7by5f5j5qj7kchflwx7dzh49hbkw1jvwrx655";
>    };
>  
>    nativeBuildInputs = [ gnome3.vala valadoc  gobjectIntrospection meson ninja pkgconfig ];
>    buildInputs = [ glib gnome3.libgee libxml2 json_glib libsoup libarchive ];

0.6.1 apparently dropped dependency on libxml2: https://github.com/GNOME/libhttpseverywhere/releases/tag/0.6.1
