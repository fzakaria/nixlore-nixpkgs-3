From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 07:09:11 +0000
Message-ID: <84433.rc403871720@nixpkgs.nixlore.dev>
In-Reply-To: <84433.rc403855449@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.rc403855449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403871720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
>          '';
>        };
>  
> +      enableFortiSSL = mkOption {

I do not see a problem with changing defaults, as long as it is properly documented in release notes. We should not have made the option so fat by default in the first place.
