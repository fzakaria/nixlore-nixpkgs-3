From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rdma-core: 27.0 -> 28.0, update RXE module
Date: Thu, 12 Mar 2020 21:13:21 +0000
Message-ID: <81277.rc391896765@nixpkgs.nixlore.dev>
In-Reply-To: <81277.rc391802925@nixpkgs.nixlore.dev>
References: <81277@nixpkgs.nixlore.dev> <81277.rc391802925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81277#discussion_r391896765
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -26,11 +26,6 @@ in stdenv.mkDerivation {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace providers/rxe/rxe_cfg.in \

Yes, see https://github.com/linux-rdma/rdma-core/pull/678
