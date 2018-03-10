From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 12:05:29 +0000
Message-ID: <34416.rc173620469@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.c40e0af60cfb@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.c40e0af60cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173620469
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1kj74c9zy9yxkjx7pz96mzqc13cf10yfmlgprr8sfd4ay192bzi2";
> +  };
> +
> +  nativeBuildInputs = [
> +    vala intltool pkgconfig
> +  ];
> +
> +  configureFlags = [ "--disable-static" ];

Shouldn't be needed.
