From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.2.3 -> 2.3.1
Date: Sat, 30 Dec 2017 11:28:26 +0000
Message-ID: <33170.rc159121139@nixpkgs.nixlore.dev>
In-Reply-To: <33170.rc159114223@nixpkgs.nixlore.dev>
References: <33170@nixpkgs.nixlore.dev> <33170.rc159114223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33170#discussion_r159121139
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    src = fetchurl {
>      url = "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz";
> -    sha256 = "0myqarwny9p53g2gmwmg1mcn17jlx5ah0bri13panhf7ryvmrzhk";
> +    sha256 = "1qk7jicni5g8acpjybrwnwf7zknk3b0mxiv5876lrsajcxdxwnf4";
>    };
>  
> -  outputs = [ "out" "doc" ];
> +  outputs = [ "out" ];

The documentation has been moved from the main repository into a [doc repository](https://github.com/wallabag/doc) (see https://github.com/wallabag/wallabag/issues/3114).
