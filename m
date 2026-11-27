From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:44:41 +0000
Message-ID: <582923.rc4720124273@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.7a05c2b9bfd6@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.7a05c2b9bfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720124273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134441.EaVe4rJj_rRPw0J6YS_91hhHzdHcvB3cxVr1F2Zn4O0@z>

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

We should ask upstream to tag this release and new ones
