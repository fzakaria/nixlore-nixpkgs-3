From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:46:32 +0000
Message-ID: <601349.rc5057063395@nixpkgs.nixlore.dev>
In-Reply-To: <601349.rc5056925751@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.rc5056925751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5057063395
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-4i5JNtH/jpWtzfhp0+TkZCBkPbfLtTjmGG1mzJdy8zo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    rustPlatform.bindgenHook
> +    cmake

This worked, thank you so much for the nice, detailed review. <3
