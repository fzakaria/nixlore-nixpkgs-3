From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: 2.3.1 -> 2.3.2
Date: Tue, 15 Oct 2019 14:53:39 +0000
Message-ID: <70681.rc335002386@nixpkgs.nixlore.dev>
In-Reply-To: <70681.patch.148552a0c680@nixpkgs.nixlore.dev>
References: <70681@nixpkgs.nixlore.dev> <70681.patch.148552a0c680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70681#discussion_r335002386
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -4,13 +4,13 @@
> [...]
>      owner = "debauchee";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1dakpgs4jcwg06f45xg6adc83jd2qnpywmjm1z7g0hzd2vd0qg4k";
> +    sha256 = "1gbg3p7c0vcsdzsjj1ssx6k8xpj3rpyvais12266f0xvnbvihczd";
>    };
>  
>    buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat qtbase ];

`cmake` should be in `nativeBuildInputs`
