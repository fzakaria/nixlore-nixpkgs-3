From: "simon-andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Tue, 22 Dec 2026 00:15:33 +0000
Message-ID: <596192.rc5009807786@nixpkgs.nixlore.dev>
In-Reply-To: <596192.rc4842397041@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.rc4842397041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r5009807786
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];
> +
> +  meta = {
> +    description = "Harlequin adapter for Snowflake";
> +    homepage = "https://github.com/tconbeer/harlequin-snowflake";
> +    changelog = "https://github.com/tconbeer/harlequin-snowflake/blob/v${finalAttrs.version}/CHANGELOG.md";

Applied.
