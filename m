From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Wed, 16 Dec 2026 14:53:11 +0000
Message-ID: <600453.rc4947843116@nixpkgs.nixlore.dev>
In-Reply-To: <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4947843116
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216145311.Gg6rBqCFhKm-Fgdv5X3mxhwhhPPuKNJ8QGTKPbLDqqA@z>

> diff --git a/pkgs/by-name/pr/proton-lumo-code/package.nix b/pkgs/by-name/pr/proton-lumo-code/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = {
> +    description = "Terminal coding agent built on Lumo, Proton's AI assistant";
> +    homepage = "https://proton.me/lumo/code";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ WitteShadovv ];

Please add me too

```suggestion
    maintainers = with lib.maintainers; [
      PerchunPak
      WitteShadovv
     ];
```
