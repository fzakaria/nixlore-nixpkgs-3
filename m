From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:33:24 +0000
Message-ID: <598685.rc4950320262@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4949420288@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4949420288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4950320262
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216173324.bTP-ydXqUAjAb5MtWaRUgNiqG5oj9xRRSEnTAYqGyRI@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.installMethod=nix"
> +  ];
> +
> +  doInstallCheck = true;

You could call this resolved.
