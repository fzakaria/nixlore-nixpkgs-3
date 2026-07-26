From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Sun, 26 Jul 2026 14:40:30 +0000
Message-ID: <479537.rc3652724800@nixpkgs.nixlore.dev>
In-Reply-To: <479537.rc3652169233@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.rc3652169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r3652724800
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260726144030._HK_qsyyd9Wo5k_kjQ7FGyBOqlFRvfEAIzQAS6LNDTA@z>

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

I plan to send an follow-up PR as soon as this merges to update to the latest version.
