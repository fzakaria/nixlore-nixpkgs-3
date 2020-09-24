From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-chili: init at 0.5.5
Date: Thu, 24 Sep 2020 02:01:24 +0000
Message-ID: <70495.rc493995436@nixpkgs.nixlore.dev>
In-Reply-To: <70495.patch.0290d1b1d638@nixpkgs.nixlore.dev>
References: <70495@nixpkgs.nixlore.dev> <70495.patch.0290d1b1d638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70495#discussion_r493995436
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chili/plasma-chili.nix b/pkgs/data/themes/chili/plasma-chili.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/share/sddm/themes/plasma-chili
> +    mv * $out/share/sddm/themes/plasma-chili/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ illegalprime ];
> +    homepage = https://github.com/MarianArlt/sddm-chili;

please quote per RFC 45 https://github.com/NixOS/rfcs/pull/45
