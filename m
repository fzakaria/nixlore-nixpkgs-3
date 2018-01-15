From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcm2niix: init at 1.0.20170130
Date: Mon, 15 Jan 2018 06:04:25 +0000
Message-ID: <33883.rc161436120@nixpkgs.nixlore.dev>
In-Reply-To: <33883.patch.245a67df8bc4@nixpkgs.nixlore.dev>
References: <33883@nixpkgs.nixlore.dev> <33883.patch.245a67df8bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33883#discussion_r161436120
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, libyamlcpp
> +}:
> +
> +let
> +  version = "v1.0.20170130";
> +  sha256 = "1f2nzd8flp1rfn725bi64z7aw3ccxyyygzarxijw6pvgl476i532";

Please move to `fetchFromGitHub`.
