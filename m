From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-globalprotect: init at 7.08
Date: Tue, 13 Nov 2018 10:57:09 +0000
Message-ID: <49927.rc232988929@nixpkgs.nixlore.dev>
In-Reply-To: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev> <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927#discussion_r232988929
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5980,6 +5980,16 @@ with pkgs;
>      openssl = null;
>    };
>  
> +  openconnect-globalprotect = openconnect-globalprotect_gnutls;

I think this attribute will be enough for the top level, and leave the rest of the configuration to overrides. Three versions seems a bit much.
