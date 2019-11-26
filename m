From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Tue, 26 Nov 2019 13:49:36 +0000
Message-ID: <74242.rc350751043@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc350749285@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc350749285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r350751043
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "linuxmint";
> +    repo = "xapps";
> +    rev = "${version}";
> +    sha256 = "08fkypbx1j1kp3hp0y88idbj0la17hjwmw2w6f6jijwdipgwax7b";
> +  };
> +
> +  patches = [
> +    ./py-override.patch

I believe it's a patch I wrote for @cawilliamson from https://github.com/linuxmint/xapps/pull/65.
