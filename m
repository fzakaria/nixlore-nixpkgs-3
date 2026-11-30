From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:40 +0000
Message-ID: <582923.rc4738732100@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720124273@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738732100
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114940.4jwzbZ3NteoYfSZlGpV2Lz4SKd609C5E3_JWSIPlymY@z>

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "fair-async-rlock";
> +  version = "1.0.7";
> +  pyproject = true;
> +
> +  # Upstream publishes no tags; this is the commit that `setup.py` reports as
> +  # 1.0.7.

Asked upstream: Joshuaalbert/FairAsyncRLock#31. The package keeps pinning the commit `setup.py` reports as 1.0.7 until a tag exists.
