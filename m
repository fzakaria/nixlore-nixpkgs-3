From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Mon, 08 Apr 2019 09:07:09 +0000
Message-ID: <57036.rc272948902@nixpkgs.nixlore.dev>
In-Reply-To: <57036.rc272852745@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev> <57036.rc272852745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#discussion_r272948902
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -36,6 +36,36 @@ in
>          '';
>      };
>  
> +    services.minidlna.friendlyName = mkOption {
> +      type = types.str;
> +      default = "${config.networking.hostName} MiniDLNA";

ok
