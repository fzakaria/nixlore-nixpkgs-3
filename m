From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 13:54:53 +0000
Message-ID: <68608.rc324688402@nixpkgs.nixlore.dev>
In-Reply-To: <68608.rc324687778@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev> <68608.rc324687778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r324688402
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -38,8 +38,22 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> +    systemd.packages = [ cfg.package ];

Yeah, that makes sense.
