From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2015-11-18 -> 2016-08-30
Date: Sat, 17 Sep 2016 08:54:22 +0000
Message-ID: <18499.rc79279693@nixpkgs.nixlore.dev>
In-Reply-To: <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
References: <18499@nixpkgs.nixlore.dev> <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18499#discussion_r79279693
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -18,10 +20,6 @@ stdenv.mkDerivation rec {
>      chmod -x $dest/*.ttf
>    '';
>  
> -  outputHashAlgo = "sha256";
> -  outputHashMode = "recursive";
> -  outputHash = "0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca";

@rycee

I applied the patch, and got:

```
output path ‘/nix/store/a20l7a5jr7zvic1269lwfhjwxap09bs4-google-fonts-2016-08-30’ has r:sha256 hash ‘0wh1pq5i87v6nqq8q8m5chrlfd7rfnp21miklsilbdl429jci76z’ when ‘0wm09y1mddyg8sr5fp2ckqblw0zi59acwzw7i16alpmspwxishw9’ was expected
```
