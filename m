From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Wed, 02 Dec 2026 22:27:24 +0000
Message-ID: <596192.rc4776997595@nixpkgs.nixlore.dev>
In-Reply-To: <596192.patch.ecd8b5ffe4e8@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.patch.ecd8b5ffe4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r4776997595
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202222724.BjkQFKcBaXNbb8Ocs_HB6KdgYYMRc0xhOePgCMiWSHs@z>

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "harlequin-snowflake";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Can you use the source from github directly by any chance?

https://github.com/tconbeer/harlequin-snowflake
