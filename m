From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Fri, 28 Aug 2026 00:13:13 +0000
Message-ID: <555829.rc3876830577@nixpkgs.nixlore.dev>
In-Reply-To: <555829.patch.651b66243012@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.patch.651b66243012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3876830577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828001313.RB4NB742IIVVHOOxVL3lIoeMRoxl0obPyY8ik1WQUy0@z>

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +    enableCli = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = ''
> +        Whether to install `caelestia-cli` alongside the shell.
> +        The CLI is required for wallpaper management, screenshotting, screen recording, and IPC controls.
> +      '';
> +    };

I do not see why someone would not want this cli
