From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Mon, 28 Feb 2022 19:20:23 +0000
Message-ID: <77622.rc816181924@nixpkgs.nixlore.dev>
In-Reply-To: <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r816181924
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -80,6 +80,7 @@ in {
>            Reboot the system into the new generation instead of a switch
>            if the new generation uses a different kernel, kernel modules
>            or initrd than the booted system.
> +          See `rebootWindow` for configuring the times at which a reboot is allowed.

NixOS options currently still need to use DocBook unfortunately :sweat_smile:
```suggestion
          See <option>rebootWindow</option> for configuring the times at which a reboot is allowed.
```
