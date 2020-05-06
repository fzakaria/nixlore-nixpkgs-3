From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Wed, 06 May 2020 07:23:17 +0000
Message-ID: <86124.rc420591175@nixpkgs.nixlore.dev>
In-Reply-To: <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r420591175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -1,28 +1,42 @@
> [...]
> +      url = "https://github.com/hoyon/mpv-mpris/commit/f1482350868bf20e4575f923943ec998469b255e.patch";
> +      sha256 = "1lqy867wpmj6hv3zgi6g679a7x3dv5skpw24hwd05b28galnyd4l";
> +    })
> +  ];
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
>    buildInputs = [ gobject-introspection mpv ];

I see no mention of gobject-introspection, only glib.
