From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.connector-x: init at 0.4.5
Date: Mon, 23 Mar 2026 04:58:12 +0000
Message-ID: <478929.rc2972846846@nixpkgs.nixlore.dev>
In-Reply-To: <478929.rc2971307558@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev> <478929.rc2971307558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929#discussion_r2972846846
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260323045812.OWOZMZjQB56kbT985oE1cCJXNXSV1HVMx0E-WzWvEXE@z>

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

I forgot to change that. I have already corrected the issue.
