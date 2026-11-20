From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-calendar-app: init at 1.144.0
Date: Fri, 20 Nov 2026 09:47:56 +0000
Message-ID: <587863.rc4640935646@nixpkgs.nixlore.dev>
In-Reply-To: <587863.patch.5d52d91ee760@nixpkgs.nixlore.dev>
References: <587863@nixpkgs.nixlore.dev> <587863.patch.5d52d91ee760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587863#discussion_r4640935646
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120094756.zOmCcYqBeksGYez1LCo0AtpvFeFM68JxZkrHjocLJQk@z>

> diff --git a/pkgs/by-name/no/notion-calendar-app/package.nix b/pkgs/by-name/no/notion-calendar-app/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "notion-calendar-app";
> +  version = "1.143.0";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://calendar-desktop-release.notion-static.com/Notion%20Calendar-1.143.0-arm64.dmg";
> +    hash = "sha512-jzSN89EHYudwR6NrgCR2C1SOvGPY9Te2XjudEkXh91RBob1fZUOc77+Mi8UAUGjPwYKfgUWFeXli0xLMvUCR1g==";

fwiw nixpkgs usually uses `sha256` hashes.
