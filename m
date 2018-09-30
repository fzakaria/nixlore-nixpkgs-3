From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 21:43:44 +0000
Message-ID: <47563.rc221474534@nixpkgs.nixlore.dev>
In-Reply-To: <47563.patch.bbc0f6f005fa@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev> <47563.patch.bbc0f6f005fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#discussion_r221474534
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -783,19 +784,6 @@ in
>  
>      services.dbus.enable = true;
>  
> -    system.activationScripts.systemd = stringAfter [ "groups" ]
> -      ''
> -        mkdir -m 0755 -p /var/lib/udev

Same for this one
