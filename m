From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Fri, 11 Dec 2026 15:22:17 +0000
Message-ID: <600453.rc4889757991@nixpkgs.nixlore.dev>
In-Reply-To: <600453.rc4882635506@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.rc4882635506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4889757991
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152217.pL1uelTU4JEogjDFq0MTUnGFf5xFbT10AHbf-bXeTgg@z>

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

Sure but the fact that it pulls in proprietary software and there’s no way to separate the unfree software from the free software means that in my mind we should mark the whole thing as unfree
