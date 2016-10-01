From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openclonk
Date: Sat, 01 Oct 2016 12:13:12 +0000
Message-ID: <17931.rc81449146@nixpkgs.nixlore.dev>
In-Reply-To: <17931.patch.d98364359efe@nixpkgs.nixlore.dev>
References: <17931@nixpkgs.nixlore.dev> <17931.patch.d98364359efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17931#discussion_r81449146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openclonk/default.nix b/pkgs/games/openclonk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pkgconfig gtest gmock readline epoxy at_spi2_core dbus libxml2
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Free multiplayer action game in which you control clonks, small but witty and nimble humanoid beings";
> +    homepage = "http://openclonk.org";
> +    license = if enableSoundtrack then licenses.unfreeRedistributable else licenses.isc;
> +    platforms = platforms.all;

do you want to maintain this?
