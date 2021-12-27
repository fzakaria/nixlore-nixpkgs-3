From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Mon, 27 Dec 2021 13:28:36 +0000
Message-ID: <67576.rc775499390@nixpkgs.nixlore.dev>
In-Reply-To: <67576.rc342731326@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.rc342731326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r775499390
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -28,50 +32,73 @@
> [...]
> +    libxslt
> +    gobject-introspection
> +    wrapGAppsHook
> +    perl
>    ];
>  
>    buildInputs = [
> +    python3

Good news! `makeBinaryWrapper` is a thing now: https://github.com/NixOS/nixpkgs/pull/124556
