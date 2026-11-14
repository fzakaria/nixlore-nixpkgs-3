From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sat, 14 Nov 2026 00:43:50 +0000
Message-ID: <572204.rc4570317614@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570317614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114004350.ix5gwcCeag4OwDOlNHha37R-TVZP-P3FEZLpCPcFA_0@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  runCommand,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "pyproject-fmt";
> +  version = "2.30.3";
> +  pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```

Not needed anymore. That's the new default.
