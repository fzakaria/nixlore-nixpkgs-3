From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update arduino to 1.8.9
Date: Fri, 06 Sep 2019 18:06:55 +0000
Message-ID: <68211.rc321850109@nixpkgs.nixlore.dev>
In-Reply-To: <68211.patch.1f27e8508eb5@nixpkgs.nixlore.dev>
References: <68211@nixpkgs.nixlore.dev> <68211.patch.1f27e8508eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68211#discussion_r321850109
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
>      url = "http://downloads.arduino.cc/arduino-${version}-${teensy_architecture}.tar.xz";
>      sha256 =
>        lib.optionalString ("${teensy_architecture}" == "linux64")
> -        "1f8s3by5lc6fazyaa9zc9kz3ar8zj8jabab1fy5jzh49fbd8bydx"
> +        "1lv4in9j0r8s0cis4zdvbk2637vlj12w69wdxgcxcrwvkcdahkpa"
>        + lib.optionalString ("${teensy_architecture}" == "linux32")
>          "1r9ral9aq5vp02dwgagifk5h403l7knxdyi1w23rqpcbbpa423lw"

the other architectures should be updated as well, otherwise they will be broken.
