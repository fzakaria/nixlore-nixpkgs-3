From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmusicbrainz5: 5.0.1 -> 5.1.0
Date: Tue, 25 Oct 2016 16:19:47 +0000
Message-ID: <19865.rc84942365@nixpkgs.nixlore.dev>
In-Reply-To: <19865.patch.7ad7691ffcdf@nixpkgs.nixlore.dev>
References: <19865@nixpkgs.nixlore.dev> <19865.patch.7ad7691ffcdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19865#discussion_r84942365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmusicbrainz/5.x.nix b/pkgs/development/libraries/libmusicbrainz/5.x.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/downloads/metabrainz/libmusicbrainz/${name}.tar.gz";
> -    md5 = "a0406b94c341c2b52ec0fe98f57cadf3";
> -  };
> +    sha256 = "1mc2vfsnyky49s25yc64zijjmk4a8qgknqw21l5n58sra0f5x9qw";
> +};

Gonna fix that quickly.
