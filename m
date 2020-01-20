From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Mon, 20 Jan 2020 01:29:57 +0000
Message-ID: <77868.rc368342363@nixpkgs.nixlore.dev>
In-Reply-To: <77868.rc368249370@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.rc368249370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r368342363
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, lz4
> +, lzop
> +, zstd
> +, xz
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dracut";

`pname` is just name right and then combined with `version` right?
