From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:39:49 +0000
Message-ID: <48180.rc224579225@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224435290@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224435290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224579225
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -  buildInputs = [ ncurses libffi libxml2 zlib ];
> +  buildInputs = [
> +    openssl
> +    ncurses
> +    libffi
> +    libxml2
> +    zlib
> +  ];

I don't blame you for the lack of maintenance, if I could I would stop myself from starting this update in the first place. Not the most pleasant experience and took way more time than expected. Hopefully they will change their dependencies less in the future or make the whole build system a little more packaging friendly.
