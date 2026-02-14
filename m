From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.connector-x: init at 0.4.5
Date: Sat, 14 Feb 2026 14:01:24 +0000
Message-ID: <478929.rc2807522490@nixpkgs.nixlore.dev>
In-Reply-To: <478929.patch.e659e6bd3cf5@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev> <478929.patch.e659e6bd3cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929#discussion_r2807522490
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260214140124.VgRhUQTyrvRNMSJ2J0wzwh2mFfygJHxQryJaQ58YOFU@z>

> diff --git a/pkgs/development/python-modules/connector-x/default.nix b/pkgs/development/python-modules/connector-x/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  meta = {
> +    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
> +    homepage = "https://github.com/sfu-db/connector-x";
> +    changelog = "https://github.com/sfu-db/connector-x/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ deimelias ];
> +    mainProgram = "connector-x";

I couldn't find a CLI called `connector-x`, so is this necessary?
```suggestion
```
