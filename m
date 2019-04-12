From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Fri, 12 Apr 2019 19:04:13 +0000
Message-ID: <59242.rc275029157@nixpkgs.nixlore.dev>
In-Reply-To: <59242.rc274494868@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev> <59242.rc274494868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#discussion_r275029157
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-screenshot/default.nix b/pkgs/desktops/deepin/deepin-screenshot/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cmake
> +    pkgconfig
> +    qttools
> +    deepin.setupHook
> +  ];
> +
> +  buildInputs = [
> +    # dde-file-manager

* patch here https://github.com/NixOS/nixpkgs/pull/59242/commits/f3c5992644a0704408a193d517a51aa989cbea5e
* deepin pr https://github.com/linuxdeepin/deepin-screenshot/pull/52
