From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.emuscv: init at 0-unstable-2026-10-14
Date: Thu, 10 Sep 2026 09:27:34 +0000
Message-ID: <537214.rc3977581874@nixpkgs.nixlore.dev>
In-Reply-To: <537214.patch.a1b0fc12c34a@nixpkgs.nixlore.dev>
References: <537214@nixpkgs.nixlore.dev> <537214.patch.a1b0fc12c34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537214#discussion_r3977581874
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910092734.EUxiNSgDrrLx4lppCIvDoD75QK0wnrKrF3VkiNfZIbs@z>

> diff --git a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "MaaaX-EPOCH84";
> +    repo = "libretro-emuscv";
> +    rev = "9c94f7c7fc9906133092ba1cf2adb8f4354236fb";
> +    hash = "sha256-dY5rePjFPWljyqvJox2yTEkV2nsT9IDcT4ViT0HF9dE=";
> +  };
> +
> +  extraBuildInputs = [ SDL2 ];
> +  extraNativeBuildInputs = [ SDL2 ];

Probably only `extraBuildInputs` should be sufficient.
