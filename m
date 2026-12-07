From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:15:08 +0000
Message-ID: <564975.rc4823774402@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823774402
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101508.zcXEq60LfFzxhtiBdBNWG48FXz4ipJo5dgjRd2FrUGk@z>

> diff --git a/pkgs/by-name/th/theme-forge-stellar-loom/package.nix b/pkgs/by-name/th/theme-forge-stellar-loom/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Knowledge-Forge-AI/theme-forge-stellar-loom/releases/download/v0.3.0/knowledge-forge-ai-theme-forge-stellar-loom-0.3.0.tgz";
> +    hash = "sha256-vwDudZVz+hezyBkbcxUKe4x4dJH7I6rIJfQRbi3VJHQ=";
> +  };
> +
> +  # Upstream's release contains readable, transpiled JavaScript and no runtime
> +  # npm dependencies. This installs those published files, not a TypeScript build.
> +  sourceRoot = "package";

???
