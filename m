From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome-video-effects:_0.4.3_=E2=86=92_0.5.0?=
Date: Mon, 19 Aug 2019 16:41:48 +0000
Message-ID: <66934.rc315306465@nixpkgs.nixlore.dev>
In-Reply-To: <66934.patch.b80da194fd9d@nixpkgs.nixlore.dev>
References: <66934@nixpkgs.nixlore.dev> <66934.patch.b80da194fd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66934#discussion_r315306465
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnome-video-effects/default.nix b/pkgs/development/libraries/gnome-video-effects/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
> -    sha256 = "06c2f1kihyhawap1s3zg5w7q7fypsybkp7xry4hxkdz4mpsy0zjs";
> +    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1j6h98whgkcxrh30bwvnxvyqxrxchgpdgqhl0j71xz7x72dqxijd";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig intltool ];
> +  nativeBuildInputs = [ pkgconfig meson ninja gettext ];

same as https://github.com/NixOS/nixpkgs/pull/66934/commits/9df736b4910a030743c0d9528998399e8b3eca76#r315306373 style
