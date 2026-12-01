From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Tue, 01 Dec 2026 23:08:39 +0000
Message-ID: <587988.rc4762330571@nixpkgs.nixlore.dev>
In-Reply-To: <587988.patch.bd04a2925580@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev> <587988.patch.bd04a2925580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#discussion_r4762330571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201230839.g_4sjYDBYIFxlnC2hHV9-B2_xhtm0OQJQDycDvL-07I@z>

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # The upstream binaries are already stripped
> +  dontStrip = true;

Does any of these 3 options break something? if not, please keep them on
