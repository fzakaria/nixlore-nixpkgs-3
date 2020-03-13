From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raft-canonical: 0.9.6 -> 0.9.17, dqlite: 1.0.0 -> 1.4.0, lxd: 3.18 -> 3.22
Date: Fri, 13 Mar 2020 09:25:41 +0000
Message-ID: <76911.rc392113911@nixpkgs.nixlore.dev>
In-Reply-To: <76911.rc391987214@nixpkgs.nixlore.dev>
References: <76911@nixpkgs.nixlore.dev> <76911.rc391987214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76911#discussion_r392113911
X-GitHub-Login: wucke13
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

Sure, wouldn't be the first time on this PR...
