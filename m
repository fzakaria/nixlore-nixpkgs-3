From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.31.6
Date: Sat, 14 Nov 2026 00:44:15 +0000
Message-ID: <572204.rc4570319644@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570319644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114004415.HwDoY9L2Vk0Sy0l7w6Ll2dTRVZCDVoSaoG1n7FPWkBg@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {
> +    pname = "pyproject_fmt";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-9yffmmh9Y7j6ApdXFhG6HCUUZ4fdODb6gFz1taYSCIc=";
> +  };

Could we use `fetchFromGitHub` instead?
