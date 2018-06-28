From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:13:20 +0000
Message-ID: <39981.rc198918315@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198918315
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -0,0 +1,139 @@
> [...]
> +, pip
> +, jupyter_core
> +}:
> +
> +buildPythonPackage rec {
> +  format = "other";
> +  version = sage-src.version;
> +  name = "sagelib-${version}";

`pname = "sagelib";` instead
