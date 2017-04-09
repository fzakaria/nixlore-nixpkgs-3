From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tig: 2.2 -> 2.2.1
Date: Sun, 09 Apr 2017 17:12:55 +0000
Message-ID: <24770.rc110547537@nixpkgs.nixlore.dev>
In-Reply-To: <24770.patch.8043e416e638@nixpkgs.nixlore.dev>
References: <24770@nixpkgs.nixlore.dev> <24770.patch.8043e416e638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24770#discussion_r110547537
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/tig/default.nix b/pkgs/applications/version-management/git-and-tools/tig/default.nix
> @@ -3,11 +3,11 @@
> [...]
>    src = fetchurl {
> -    url = "http://jonas.nitro.dk/tig/releases/${name}.tar.gz";
> -    sha256 = "0k3m894vfkgkj7xbr0j6ph91351dl6id5f0hk2ksjp5lmg9i6llg";
> +    url = "https://github.com/jonas/tig/releases/download/${name}/${name}.tar.gz";
> +    sha256 = "0wgsqdly3jd9c7b0ibb5vwsv4js19c5hi0698nf1fnfyjq40hj0b";
>    };
>  
>    buildInputs = [ ncurses asciidoc xmlto docbook_xsl readline git makeWrapper ]

makeWrapper belongs in nativeBuildInputs
