From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.xautolock: add module
Date: Tue, 09 May 2017 08:43:01 +0000
Message-ID: <25578.rc115436293@nixpkgs.nixlore.dev>
In-Reply-To: <25578.patch.9d1db321feec@nixpkgs.nixlore.dev>
References: <25578@nixpkgs.nixlore.dev> <25578.patch.9d1db321feec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25578#discussion_r115436293
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +          description = ''
> +            Idle time to wait until xautolock locks the computer.
> +          '';
> +        };
> +
> +        locker = mkOption {
> +          example = "i3lock -i /path/to/img";

Is there a sane default locker option for instances i3lock?
