From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Fri, 28 Feb 2020 22:28:40 +0000
Message-ID: <81306.rc385951842@nixpkgs.nixlore.dev>
In-Reply-To: <81306.rc385945490@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev> <81306.rc385945490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#discussion_r385951842
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19711,6 +19711,7 @@ in
>    swaylock = callPackage ../applications/window-managers/sway/lock.nix { };
>  
>    swaylock-fancy = callPackage ../applications/window-managers/sway/lock-fancy.nix { };
> +  swaylock-effects = callPackage ../applications/window-managers/sway/lock-effects.nix { };

And I'd also put `-effects` before `-fancy`, just to keep it sorted alphabetically.
