From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipbt: init at 20190601.d1519e0
Date: Tue, 31 Mar 2020 14:51:37 +0000
Message-ID: <82177.rc400977119@nixpkgs.nixlore.dev>
In-Reply-To: <82177.patch.db397cd2ffd8@nixpkgs.nixlore.dev>
References: <82177@nixpkgs.nixlore.dev> <82177.patch.db397cd2ffd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82177#discussion_r400977119
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipbt/default.nix b/pkgs/tools/misc/ipbt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ perl ];
> +  buildInputs = [ ncurses ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A high-tech ttyrec player for Unix";
> +    homepage    = https://www.chiark.greenend.org.uk/~sgtatham/ipbt/;
> +    license     = licenses.mit;

Please don't align on `=`.
