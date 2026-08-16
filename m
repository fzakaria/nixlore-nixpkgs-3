From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.36
Date: Sun, 16 Aug 2026 17:20:44 +0000
Message-ID: <551905.rc3792327920@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3792327920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816172044.Es39k3dbRCueG8tbggNV7OuQ9K8L3IfwSHCq-znSZLE@z>

> diff --git a/pkgs/by-name/y4/y4/package.nix b/pkgs/by-name/y4/y4/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "y4";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

for the tests we probably need to fetch from github
