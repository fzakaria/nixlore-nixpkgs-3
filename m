From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mempalace: init at 3.3.3
Date: Wed, 23 Dec 2026 19:06:06 +0000
Message-ID: <514385.rc5037338357@nixpkgs.nixlore.dev>
In-Reply-To: <514385.patch.6b55361c9327@nixpkgs.nixlore.dev>
References: <514385@nixpkgs.nixlore.dev> <514385.patch.6b55361c9327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514385#discussion_r5037338357
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mempalace/default.nix b/pkgs/development/python-modules/mempalace/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  scipy,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mempalace";
> +  version = "3.12.0";
> +  pyproject = true;
> +  __structuredAttrs = true;

You dont need this for python its enabled by default
