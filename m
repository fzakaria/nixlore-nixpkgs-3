From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 07:47:49 +0000
Message-ID: <35308.rc169875684@nixpkgs.nixlore.dev>
In-Reply-To: <35308.rc169851610@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev> <35308.rc169851610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#discussion_r169875684
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -1,37 +1,55 @@
> [...]
> +      sha256 = "1ffgbdfg80yq5vahjrvdd4f8xsp32ksm9vyasfmc7hzhx294s78w";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
> -    cmake pkgconfig gettext intltool
> -    xmlto docbook_xsl docbook_xml_dtd_45
> +    meson ninja pkgconfig gettext intltool

Done
