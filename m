From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Mon, 05 Feb 2018 06:34:42 +0000
Message-ID: <34546.rc165890519@nixpkgs.nixlore.dev>
In-Reply-To: <34546@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165890519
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
> +This is broken as nix unsets the $USER environment variable

Would setting the variable fix this? We should also set patch upstream, would quoting the variables work?
