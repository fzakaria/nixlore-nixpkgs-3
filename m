From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rdma-core: 27.0 -> 28.0, update RXE module
Date: Thu, 12 Mar 2020 18:09:44 +0000
Message-ID: <81277.rc391802925@nixpkgs.nixlore.dev>
In-Reply-To: <81277.patch.505bccfdc7af@nixpkgs.nixlore.dev>
References: <81277@nixpkgs.nixlore.dev> <81277.patch.505bccfdc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81277#discussion_r391802925
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -26,11 +26,6 @@ in stdenv.mkDerivation {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace providers/rxe/rxe_cfg.in \

So rxe_cfg is gone completely from the package?
