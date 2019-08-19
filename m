From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] translations for libreoffice-still and libreoffice-fresh, mythtv 29.1 -> 30.0
Date: Mon, 19 Aug 2019 20:31:49 +0000
Message-ID: <66975.rc315398088@nixpkgs.nixlore.dev>
In-Reply-To: <66975@nixpkgs.nixlore.dev>
References: <66975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66975#discussion_r315398088
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/still.nix b/pkgs/applications/office/libreoffice/still.nix
> @@ -13,7 +13,7 @@
>  , librevenge, libe-book, libmwaw, glm, glew, gst_all_1
>  , gdb, commonsLogging, librdf_rasqal, wrapGAppsHook
>  , gnome3, glib, ncurses, epoxy, gpgme
> -, langs ? [ "ca" "cs" "de" "en-GB" "en-US" "eo" "es" "fr" "hu" "it" "ja" "nl" "pl" "ru" "sl" "zh-CN" ]
> +, langs ? [ "ab" "af" "am" "an" "ar" "as" "ast" "az" "be" "bg" "bn" "bn-IN" "bo" "br" "brx" "bs" "ca" "ca-valencia" "cs" "cy" "da" "de" "dgo" "dsb" "dz" "el" "en-GB" "en-ZA" "eo" "es" "et" "eu" "fa" "fi" "fr" "fy" "ga" "gd" "gl" "gu" "gug" "he" "hi" "hr" "hsb" "hu" "id" "is" "it" "ja" "jv" "ka" "kab" "kk" "kl" "km" "kmr-Latn" "kn" "ko" "kok" "ks" "ky" "lb" "lo" "lt" "lv" "mai" "mk" "ml" "mn" "mni" "mr" "my" "nb" "ne" "nl" "nn" "nr" "nso" "oc" "om" "or" "pa-IN" "pl" "pt" "pt-BR" "ro" "ru" "rw" "sah" "sa-IN" "sat" "sd" "si" "sid" "sk" "sl" "sq" "sr" "sr-Latn" "ss" "st" "sv" "sw-TZ" "szl" "ta" "te" "tg" "th" "ti" "tn" "tr" "ts" "tt" "ug" "uk" "ur" "uz" "ve" "vec" "vi" "xh" "zh-CN" "zh-TW" "zu" ]

There is also an "ALL" option. I wonder if that would be safer. I suspect these are all of them here though.
