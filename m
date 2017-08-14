From: "lzhang10" <lzhang10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix broken patch url in pkgs/tools/misc/fontforge/default.nix #28270
Date: Mon, 14 Aug 2017 21:51:09 +0000
Message-ID: <28272.rc133071148@nixpkgs.nixlore.dev>
In-Reply-To: <28272.rc133055806@nixpkgs.nixlore.dev>
References: <28272@nixpkgs.nixlore.dev> <28272.rc133055806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28272#discussion_r133071148
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [(fetchpatch {
>      name = "use-system-uthash.patch";
> -    url = "http://pkgs.fedoraproject.org/cgit/fontforge.git/plain/"
> -      + "fontforge-20140813-use-system-uthash.patch?id=8bdf933";
> -    sha256 = "0n8i62qv2ygfii535rzp09vvjx4qf9zp5qq7qirrbzm1l9gykcjy";
> +    url = "https://src.fedoraproject.org/rpms/fontforge/raw/master/f/"
> +        + "fontforge-20140813-use-system-uthash.patch";
> +    sha256 = "0v56mrya2453ml30q3l4g0pmw7vm8hpllzl1y26parj3mv4529xc";

I know. Since I didn't have access to the original file I just updated the hash to that of the content of the working URL.
