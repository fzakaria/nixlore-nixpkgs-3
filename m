From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 12:20:32 +0000
Message-ID: <605890.rc5016988071@nixpkgs.nixlore.dev>
In-Reply-To: <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.patch.016dfe1c6618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5016988071
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222122032.FYwdsXKtNu1NSModGwJ4hJJsvUfikfjU9MTywystWmA@z>

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    url = "https://osx.telegram.org/updates/Dictator-${finalAttrs.version}.dmg";
> +    hash = "sha256-0Kc94WXQlLdsGVPaxzkGlDnaXi9rVdWmoCqtJHV9HOc=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  sourceRoot = ".";

that's the default. Just remove it.
