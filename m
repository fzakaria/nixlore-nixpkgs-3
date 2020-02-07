From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: 2.2.3 -> 2020-01-29
Date: Fri, 07 Feb 2020 18:37:04 +0000
Message-ID: <78943.rc376543377@nixpkgs.nixlore.dev>
In-Reply-To: <78943.patch.422108c80216@nixpkgs.nixlore.dev>
References: <78943@nixpkgs.nixlore.dev> <78943.patch.422108c80216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78943#discussion_r376543377
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
> @@ -1,11 +1,13 @@
> [...]
> -  src = fetchurl {
> -    url = mirror://sourceforge/fceultra/Source%20Code/2.2.3%20src/fceux-2.2.3.src.tar.gz;
> -    sha256 = "0gl2i3qdmcm7v9m5kpfz98w05d8m33990jiwka043ya7lflxvrjb";
> +  src = fetchFromGitHub {
> +    owner = "TASVideos";
> +    repo = "fceux";
> +    sha256 = "0gpz411dzfwx9mr34yi4zb1hphd5hha1nvwgzxki0sviwafca992";
> +    rev = "fb8d46d9697cb24b0ebe79d84eedf282f69ab337";

I'd usually swap these lines but it doesn't really matter (only FYI, the result doesn't change).
