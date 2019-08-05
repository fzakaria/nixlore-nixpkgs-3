From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Mon, 05 Aug 2019 20:47:40 +0000
Message-ID: <65567.rc310785337@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc310539291@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc310539291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r310785337
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # compilation will fail due to -Werror=format-security
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ pkg-config cmake ];
> +  buildInputs = [ libsodium SDL2 SDL2_mixer SDL2_ttf ];
> +
> +  installPhase = ''

Done
