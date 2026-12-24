From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Thu, 24 Dec 2026 09:01:47 +0000
Message-ID: <605890.rc5044306519@nixpkgs.nixlore.dev>
In-Reply-To: <605890.rc5016988071@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.rc5016988071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5044306519
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Could you please remove the line `sourceRoot = ".";` and type `nix build .#dictator` locally? Then please tell me what happens. Maybe the LLM is hallucinating.
