From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Mon, 16 Nov 2026 22:45:59 +0000
Message-ID: <479537.rc4592712187@nixpkgs.nixlore.dev>
In-Reply-To: <479537.rc3652169233@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.rc3652169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r4592712187
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116224559.8GxWerQc0ODi2HZJ-noXu8YrWmIX7fHCMcUzZz5qgFo@z>

> diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +  versionCheckHook,
> +  testers,
> +}:
> +
> +buildGraalvmNativeImage (finalAttrs: {
> +  pname = "eca";
> +  version = "0.105.0";

Updated to `0.171.1` because why not!
