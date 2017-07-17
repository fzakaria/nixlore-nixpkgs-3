From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 17 Jul 2017 12:34:54 +0000
Message-ID: <24986.rc127695462@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648214@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r127695462
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +, libudev
> +, hunspell
> +, isocodes
> +, pkgconfig
> +, xorg
> +, libxkbcommon
> +, python3
> +, python35Packages

Originally `pythonXPackages` was used. Later I introduced `pythonX.pkgs` and made `pythonXPackages` an alias to `pythonX.pkgs`. I prefer latter but both are fine.
