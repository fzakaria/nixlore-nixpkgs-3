From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yeelight: init at 0.4.0
Date: Mon, 16 Apr 2018 22:58:42 +0000
Message-ID: <39023.rc181909602@nixpkgs.nixlore.dev>
In-Reply-To: <39023.patch.341d397b0fbb@nixpkgs.nixlore.dev>
References: <39023@nixpkgs.nixlore.dev> <39023.patch.341d397b0fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39023#discussion_r181909602
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -146,7 +146,7 @@
>      "light.tikteck" = ps: with ps; [  ];
>      "light.tplink" = ps: with ps; [  ];
>      "light.xiaomi_miio" = ps: with ps; [  ];
> -    "light.yeelight" = ps: with ps; [  ];
> +    "light.yeelight" = ps: with ps; [ yeelight ];

Regenerated after adding "yeelight" to Python packages
