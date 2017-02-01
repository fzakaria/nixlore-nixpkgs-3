From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default nixos config: add firewall options.
Date: Wed, 01 Feb 2017 12:12:16 +0000
Message-ID: <22336.rc98881037@nixpkgs.nixlore.dev>
In-Reply-To: <22336.patch.f81000d2df5e@nixpkgs.nixlore.dev>
References: <22336@nixpkgs.nixlore.dev> <22336.patch.f81000d2df5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22336#discussion_r98881037
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -588,6 +588,12 @@ sub multiLineList {
>    # Enable the OpenSSH daemon.
>    # services.openssh.enable = true;
>  
> +  # Open ports in the firewall
> +  # networking.firewall.allowedTCPPorts = [ ... ];
> +  # networking.firewall.allowedUDPPorts = [ ... ];
> +  # Or disable the firewall altogether

Here too.
