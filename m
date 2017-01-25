From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Wed, 25 Jan 2017 12:15:52 +0000
Message-ID: <21516.rc97766241@nixpkgs.nixlore.dev>
In-Reply-To: <21516.patch.a59c3038cd26@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev> <21516.patch.a59c3038cd26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#discussion_r97766241
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,21 +1,21 @@
> [...]
>        license = stdenv.lib.licenses.lgpl2Plus;
>        maintainers = [ stdenv.lib.maintainers.timbertson ];
>        platforms = stdenv.lib.platforms.all;
>      };
> +    passthru = {
> +      updateScript = ''
> +        set -e
> +        echo

Any reason for that?
