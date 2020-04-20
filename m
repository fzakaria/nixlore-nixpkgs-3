From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cni: 0.7.0 -> 0.7.1, cni-plugins: 0.8.4 -> 0.8.5
Date: Mon, 20 Apr 2020 23:47:56 +0000
Message-ID: <85641.rc411767961@nixpkgs.nixlore.dev>
In-Reply-To: <85641.patch.202b87ca998f@nixpkgs.nixlore.dev>
References: <85641@nixpkgs.nixlore.dev> <85641.patch.202b87ca998f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85641#discussion_r411767961
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cni/plugins.nix b/pkgs/applications/networking/cluster/cni/plugins.nix
> @@ -1,35 +1,37 @@
> [...]
>      owner = "containernetworking";
>      repo = "plugins";
>      rev = "v${version}";
> -    sha256 = "02kz6y3klhbriybsskn4hmldwli28cycnp2klsm2x0y9c73iczdp";
> +    sha256 = "17c8pvpn0dpda6ah7irr9hhd8sk7mnm32zv72nc5pxg1xvfpaipi";
>    };
>  
> -  goDeps = ./plugins-deps.nix;

Upstream has a `/vendor` so this seems redundant.
