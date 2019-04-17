From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtranslator: init at 3.32.0
Date: Wed, 17 Apr 2019 01:08:07 +0000
Message-ID: <59746.rc276047331@nixpkgs.nixlore.dev>
In-Reply-To: <59746.patch.5c1d710a6b7c@nixpkgs.nixlore.dev>
References: <59746@nixpkgs.nixlore.dev> <59746.patch.5c1d710a6b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59746#discussion_r276047331
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gtranslator/default.nix b/pkgs/tools/text/gtranslator/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "GNOME translation making program";
> +    homepage = https://wiki.gnome.org/Apps/Gtranslator;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ jtojnar ];
> +    platforms = platforms.unix;

Why `unix`?
