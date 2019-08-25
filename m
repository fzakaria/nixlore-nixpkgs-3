From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtstyleplugin-kvantum: use wrapQtAppsHook
Date: Sun, 25 Aug 2019 21:15:43 +0000
Message-ID: <66551.rc317415171@nixpkgs.nixlore.dev>
In-Reply-To: <66551@nixpkgs.nixlore.dev>
References: <66551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66551#discussion_r317415171
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix.orig b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix.orig
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "tsujan";
> +    repo = "Kvantum";
> +    rev = "V${version}";
> +    sha256 = "0aqlv7mj7r9vjm6pvb8pv3cyx35lgz8rjjas3k8wfdr3sqyyy25g";
> +  };
> +
> +  nativeBuildInputs = [ qmake qttools ];
> +  buildInputs = [ qtbase qtsvg qtx11extras kwindowsystem libX11 libXext  ];

```suggestion
  buildInputs = [ qtbase qtsvg qtx11extras kwindowsystem libX11 libXext ];
```
