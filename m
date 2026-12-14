From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 17:25:50 +0000
Message-ID: <560364.rc4917213806@nixpkgs.nixlore.dev>
In-Reply-To: <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4917213806
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214172550.WjuPPZDHflsznQvpy7XxoWySbyY8F5unhCfPbB2XLQM@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  lz4,
> +  pytestCheckHook,
> +  setuptools,
> +  zstandard,
> +}:
> +
> +let
> +  version = "1.4.0";

latest is 1.7.0
