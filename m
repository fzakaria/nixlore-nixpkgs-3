From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Wed, 11 Dec 2019 03:23:15 +0000
Message-ID: <74966.rc356387342@nixpkgs.nixlore.dev>
In-Reply-To: <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev> <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#discussion_r356387342
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet/default.nix b/pkgs/data/themes/sweet/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Light and dark colorful Gtk3.20+ theme";
> +    homepage    = "https://github.com/EliverLara/Sweet";
> +    license     = licenses.gpl3;
> +    maintainers = with maintainers; [ fuzen ];
> +    platforms   = platforms.linux;
> +  };

same as https://github.com/NixOS/nixpkgs/pull/74966/files#r356387267
