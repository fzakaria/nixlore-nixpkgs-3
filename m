From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: ZED config module
Date: Sat, 23 Nov 2019 19:56:23 +0000
Message-ID: <72734.rc349887440@nixpkgs.nixlore.dev>
In-Reply-To: <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
References: <72734@nixpkgs.nixlore.dev> <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72734#discussion_r349887440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -312,6 +324,26 @@ in
> [...]
> +        ZED_NOTIFY_INTERVAL_SECS = 3600;
> +        ZED_NOTIFY_VERBOSE = false;
> +
> +        ZED_USE_ENCLOSURE_LEDS = true;
> +        ZED_SCRUB_AFTER_RESILVER = false;
> +      };
> +      description = ''
> +        ZFS Event Daemon /etc/zfs/zed.d/zed.rc content

Maybe this could link to the `zed` manpage
