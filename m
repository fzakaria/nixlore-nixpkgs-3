From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Sat, 03 Feb 2018 02:55:41 +0000
Message-ID: <34546.rc165802656@nixpkgs.nixlore.dev>
In-Reply-To: <34546.r93804162@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.r93804162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165802656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/0001-Remove-environment-dependant-CMake-configuration.patch b/pkgs/applications/office/spice-up/0001-Remove-environment-dependant-CMake-configuration.patch
> @@ -0,0 +1,46 @@
> +From d6bfe4f4584a575209e790cc31756411925c73f6 Mon Sep 17 00:00:00 2001
> +From: Sam Parkinson <sam@sam.today>
> +Date: Sat, 3 Feb 2018 13:16:16 +1100
> +Subject: [PATCH] Remove environment dependant CMake configuration
> +
> +This is broken by Nix's CMake patching scripts

Do you have a reference for this? In the setup hook, I only see a borked [path replacer](https://github.com/NixOS/nixpkgs/blob/27a4a5511dc2cf9756943458d7a752617e4ad6e3/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L10).
