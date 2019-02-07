From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: Update TCP ports
Date: Thu, 07 Feb 2019 21:29:03 +0000
Message-ID: <55416.rc254875986@nixpkgs.nixlore.dev>
In-Reply-To: <55416.patch.b0e79359bd94@nixpkgs.nixlore.dev>
References: <55416@nixpkgs.nixlore.dev> <55416.patch.b0e79359bd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55416#discussion_r254875986
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -121,11 +121,12 @@ in
>      };
>  
>      networking.firewall = mkIf cfg.openPorts {
> -      # https://help.ubnt.com/hc/en-us/articles/204910084-UniFi-Change-Default-Ports-for-Controller-and-UAPs
> +      # https://help.ubnt.com/hc/en-us/articles/218506997

This new article link actually documents the ports used, the old one was the documentation for how to change the default ports.
