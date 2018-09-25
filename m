From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Tue, 25 Sep 2018 18:16:16 +0000
Message-ID: <43490.rc220300896@nixpkgs.nixlore.dev>
In-Reply-To: <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev> <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#discussion_r220300896
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
> @@ -1,43 +1,55 @@
> [...]
> -    install -Dm644 -t $out/share/doc/${pname}/Chrome extra/Chrome/*.crx
>      install -Dm644 -t $out/share/doc/${pname}        AUTHORS *.md
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "A flat theme with transparent elements for GTK 3, GTK 2 and Gnome-Shell";
> -    homepage    = https://github.com/horst3180/arc-theme;
> +    description = "[New upstream] A flat theme with transparent elements";

Maybe it is better not to change the description. `[New upstream]` may not be clear enough to convey the fact that we are using a fork of the now unmaintained package.
