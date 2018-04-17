From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalarm: init
Date: Tue, 17 Apr 2018 14:41:35 +0000
Message-ID: <38953.rc182097941@nixpkgs.nixlore.dev>
In-Reply-To: <38953.patch.3af1374665ae@nixpkgs.nixlore.dev>
References: <38953@nixpkgs.nixlore.dev> <38953.patch.3af1374665ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38953#discussion_r182097941
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalarm.nix b/pkgs/applications/kde/kalarm.nix
> @@ -0,0 +1,37 @@
> [...]
> +  qtx11extras,
> +
> +  kdepim-runtime
> +}:
> +
> +mkDerivation {
> +  name = "kalarm";
> +  meta = {

```with lib;``` and lose the lib references below.
