From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Fri, 11 Dec 2026 03:20:57 +0000
Message-ID: <600453.rc4882635506@nixpkgs.nixlore.dev>
In-Reply-To: <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4882635506
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211032057.LTbkUj0b6TW3_pGAClFJnElKRzWHL41paTAW_3LQdQo@z>

> diff --git a/pkgs/by-name/pr/proton-lumo-code/package.nix b/pkgs/by-name/pr/proton-lumo-code/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +        };
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Terminal coding agent built on Lumo, Proton's AI assistant";
> +    homepage = "https://proton.me/lumo/code";
> +    license = lib.licenses.gpl3Plus;

Iirc because it’s using non-open-source code the license needs to be unfree
