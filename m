From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 21:26:45 +0000
Message-ID: <36274.rc173572266@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173548385@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173548385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173572266
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #
> +  # For older NVIDIA GPUs you can use the following.
> +  #
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
> +  # or
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy304" ];
> +  # or
> +  # services.xserver.videoDrivers = [ "nvidiaLegacy173" ];

Right. As discussed above.
