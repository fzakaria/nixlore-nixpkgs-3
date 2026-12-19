From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb-plugin-visualmap: init at 1.0
Date: Sat, 19 Dec 2026 14:15:16 +0000
Message-ID: <604648.rc4988250283@nixpkgs.nixlore.dev>
In-Reply-To: <604648.patch.30182e074495@nixpkgs.nixlore.dev>
References: <604648@nixpkgs.nixlore.dev> <604648.patch.30182e074495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604648#discussion_r4988250283
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219141516.GaH0HdGyIm1xO5lM3YK7VkwVt64ytMQgDdkYvQEiyUs@z>

> diff --git a/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix b/pkgs/by-name/op/openrgb-plugin-visualmap/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    qt6Packages.qmake
> +    qt6Packages.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qt6Packages.qtbase
> +  ];
> +

Please add `doCheck = true`
