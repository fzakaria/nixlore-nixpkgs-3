From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.6.4 -> git-2020-01-16
Date: Fri, 17 Jan 2020 14:05:43 +0000
Message-ID: <77836.rc367950806@nixpkgs.nixlore.dev>
In-Reply-To: <77836.patch.edd636f7cd25@nixpkgs.nixlore.dev>
References: <77836@nixpkgs.nixlore.dev> <77836.patch.edd636f7cd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77836#discussion_r367950806
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -1,37 +1,40 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "Extensible Virtual Display Interface";
> -    homepage = "https://www.displaylink.com/";
> -    license = with licenses; [ lgpl21 gpl2 ];
>      platforms = platforms.linux;
> +    license = with licenses; [ lgpl21 gpl2 ];
> +    homepage = https://www.displaylink.com/;

Quotes around the url please.
