From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress-packages.dwarf-fortress_0_47_02: init
Date: Sun, 09 Feb 2020 21:10:09 +0000
Message-ID: <79630.rc376815628@nixpkgs.nixlore.dev>
In-Reply-To: <79630.patch.0b1e482bb881@nixpkgs.nixlore.dev>
References: <79630@nixpkgs.nixlore.dev> <79630.patch.0b1e482bb881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79630#discussion_r376815628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/update.sh b/pkgs/games/dwarf-fortress/update.sh
> @@ -8,8 +8,8 @@ systems='linux linux32 osx osx32
>  
>  if [ $# -eq 0 ]; then
>      versions="$(curl http://www.bay12games.com/dwarves/ \
> -		   | grep 'DOWNLOAD DWARF FORTRESS' \
> -		   | sed 's/.*DOWNLOAD DWARF FORTRESS \([0-9.]*\) .*/\1/')"
> +		   | grep 'DWARF FORTRESS CLASSIC ' \
> +		   | sed 's/.*DWARF FORTRESS CLASSIC \([0-9.]*\) .*/\1/')"
>  else

I just entered the version explicitly last time, thanks!
