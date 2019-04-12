From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Fri, 12 Apr 2019 20:45:50 +0000
Message-ID: <59242.rc275058704@nixpkgs.nixlore.dev>
In-Reply-To: <59242.rc274494868@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev> <59242.rc274494868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#discussion_r275058704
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

> Usually hardcoding, like you've been doing, is preferred.

@worldofpeace then it is my choice too. Can you do that, please?
