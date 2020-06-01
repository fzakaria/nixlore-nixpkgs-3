From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 01 Jun 2020 21:48:18 +0000
Message-ID: <88767.rc433508699@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429626167@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429626167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433508699
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    libcroco
> +    libxml2
> +    libxkbcommon
> +  ];
> +
> +  cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
> +
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

Done https://github.com/NixOS/nixpkgs/issues/36468#issuecomment-637131546
