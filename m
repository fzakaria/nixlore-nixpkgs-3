From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] Windows Subsystem for Linux
Date: Fri, 28 Jun 2019 06:07:05 +0000
Message-ID: <63049.rc298463401@nixpkgs.nixlore.dev>
In-Reply-To: <63049@nixpkgs.nixlore.dev>
References: <63049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63049#discussion_r298463401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/wsl-config.nix b/nixos/modules/virtualisation/wsl-config.nix
> @@ -0,0 +1,48 @@
> [...]
> +      gitAndTools.gitFull
> +      htop
> +      iotop
> +      sudo
> +      tmux
> +      vim_configurable
> +      wget
> +      zip

This list seems rather opinionated. Should the default packages installed in NixOS not already enough?
