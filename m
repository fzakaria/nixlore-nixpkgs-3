From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop obsolete wayland compositors
Date: Sun, 16 Jun 2019 16:19:05 +0000
Message-ID: <63195.rc294091231@nixpkgs.nixlore.dev>
In-Reply-To: <63195.rc294086837@nixpkgs.nixlore.dev>
References: <63195@nixpkgs.nixlore.dev> <63195.rc294086837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63195#discussion_r294091231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18401,10 +18398,7 @@ in
>      pulseSupport = config.pulseaudio or false;
>    };
>  
> -  velox = callPackage ../applications/window-managers/velox {
> -    stConf = config.st.conf or null;
> -    stPatches = config.st.patches or null;
> -  };
> +  way-cooler = callPackage ../applications/window-managers/way-cooler {};

@primeos No real reason, I've reverted that change
