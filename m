From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 16:51:28 +0000
Message-ID: <85039.rc693528467@nixpkgs.nixlore.dev>
In-Reply-To: <85039.patch.7af4a4050ac2@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.patch.7af4a4050ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693528467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/error-inject/default.nix b/pkgs/os-specific/linux/error-inject/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +{
> +  edac-inject = rasdaemon.inject;
> +
> +  mce-inject = stdenv.mkDerivation rec {
> +    pname = "mce-inject";
> +    version = "4cbe463";

same
