From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raft-canonical: 0.9.6 -> 0.9.17, dqlite: 1.0.0 -> 1.4.0, lxd: 3.18 -> 3.22
Date: Fri, 13 Mar 2020 01:37:26 +0000
Message-ID: <76911.rc391987214@nixpkgs.nixlore.dev>
In-Reply-To: <76911.patch.5d21d99575cd@nixpkgs.nixlore.dev>
References: <76911@nixpkgs.nixlore.dev> <76911.patch.5d21d99575cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76911#discussion_r391987214
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  , criu
>  , bash
>  }:
>  
>  buildGoPackage rec {
>    pname = "lxd";
> -  version = "3.18";
> +  version = "3.21";

3.22 was recently released, would you mind updating it? https://discuss.linuxcontainers.org/t/lxd-3-22-has-been-released/7027
