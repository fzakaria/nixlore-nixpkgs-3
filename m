From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add new fonts
Date: Wed, 25 Apr 2018 13:24:30 +0000
Message-ID: <39477.rc184056544@nixpkgs.nixlore.dev>
In-Reply-To: <39477.rc184034263@nixpkgs.nixlore.dev>
References: <39477@nixpkgs.nixlore.dev> <39477.rc184034263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39477#discussion_r184056544
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inziu-iosevka/default.nix b/pkgs/data/fonts/inziu-iosevka/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp *.ttf $out/share/fonts/truetype
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  meta = {
> +    description = "Inziu Iosevka font";
> +    homepage = https://be5invis.github.io/Iosevka/inziu;

I am having issues with Sarasa Gothic. While Inziu Iosevka is deprecated by the author, it seems more stable.
