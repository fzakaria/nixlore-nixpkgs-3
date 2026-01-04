From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 12:49:33 +0000
Message-ID: <476275.rc2659642129@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659642129
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260104124933.MkoK9L-yGkkFMpCNvmFvc3AcTi8EPblsfPw6Fyyq5Rs@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    host = lib.mkOption {
> +      type = lib.types.str;
> +      default = "::";
> +      description = "The host address to bind to.";
> +    };
> +
> +    port = lib.mkOption {

Add an `openFirewall` option.
