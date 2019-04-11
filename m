From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: init at 4.1.8
Date: Thu, 11 Apr 2019 15:52:26 +0000
Message-ID: <59242.rc274494868@nixpkgs.nixlore.dev>
In-Reply-To: <59242.patch.1bac24cd463e@nixpkgs.nixlore.dev>
References: <59242@nixpkgs.nixlore.dev> <59242.patch.1bac24cd463e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59242#discussion_r274494868
X-GitHub-Login: flokli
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

did you already figure out whether `dde-file-manager` is needed or not?
Maybe add a small comment here…
