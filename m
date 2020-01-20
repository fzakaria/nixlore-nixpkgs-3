From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Mon, 20 Jan 2020 01:30:12 +0000
Message-ID: <77868.rc368342393@nixpkgs.nixlore.dev>
In-Reply-To: <77868.rc368249387@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.rc368249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r368342393
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, zstd
> +, xz
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dracut";
> +  version = "049";
> +  src = fetchurl {

Does that fetch the releases?
