From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_bitlbee-facebook:_2015-08-27_=E2=86=92_1.1.0?=
Date: Wed, 29 Mar 2017 23:49:35 +0000
Message-ID: <24454.rc108814194@nixpkgs.nixlore.dev>
In-Reply-To: <24454.patch.2cef2c58ead2@nixpkgs.nixlore.dev>
References: <24454@nixpkgs.nixlore.dev> <24454.patch.2cef2c58ead2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24454#discussion_r108814194
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
> @@ -2,13 +2,14 @@
> [...]
> +    rev = "v${version}";
>      owner = "jgeboski";
>      repo = "bitlbee-facebook";
> -    sha256 = "1dvbl1z6fl3wswvqbs82vkqlggk24dyi8w7cmm5jh1fmaznmwqrl";
> +    sha256 = "0qclyc2zz8144dc42bhfv2xxrahpiv9j2iwq9h3cmfxszvkb8r3s";
>    };
>  
>    buildInputs = [ bitlbee autoconf automake libtool pkgconfig glib json_glib ];

Move: autoconf, automake, libtool pkgconfig into nativeBuildInputs
