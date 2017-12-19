From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Vala cleanup
Date: Tue, 19 Dec 2017 07:30:56 +0000
Message-ID: <32833.rc157680030@nixpkgs.nixlore.dev>
In-Reply-To: <32833.patch.12d081f78759@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev> <32833.patch.12d081f78759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833#discussion_r157680030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libskk/default.nix b/pkgs/development/libraries/libskk/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +    rev = version;
> +    sha256 = "092bjir866f350s4prq9q0yg34s91vmr8wbgf2vh3kcax1yj1axm";
>    };
>  
>    buildInputs = [ skk-dicts ];
> -  nativeBuildInputs = [ vala gnome_common gobjectIntrospection libtool intltool pkgconfig ];
> -  propagatedBuildInputs = [ libgee_0_8 json_glib ];
> +  nativeBuildInputs = [ vala gnome_common gobjectIntrospection libtool gettext pkgconfig ];

just out of interest, when do I use `gettext`, when do I want `intltool`?
