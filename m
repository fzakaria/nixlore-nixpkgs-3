From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] Windows Subsystem for Linux
Date: Fri, 28 Jun 2019 11:25:40 +0000
Message-ID: <63049.rc298555883@nixpkgs.nixlore.dev>
In-Reply-To: <63049.rc298463401@nixpkgs.nixlore.dev>
References: <63049@nixpkgs.nixlore.dev> <63049.rc298463401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63049#discussion_r298555883
X-GitHub-Login: ghuntley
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

Indeed they are, that's what I need to be personally productive. Before this merges we should change it ship the default packages.
