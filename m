From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: add option to store credentials
Date: Mon, 15 Jan 2018 17:01:16 +0000
Message-ID: <33890.rc161573405@nixpkgs.nixlore.dev>
In-Reply-To: <33890.rc161521343@nixpkgs.nixlore.dev>
References: <33890@nixpkgs.nixlore.dev> <33890.rc161521343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33890#discussion_r161573405
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -161,6 +166,27 @@ in
>              '';
>            };
>  
> +          authUserPass = mkOption {

Also, I guess that this use-case is not the only one which could benefit from credentials being stored somewhat safely inside the Nix store. Is there really no option to accomplish that / something planned?
