From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Wed, 18 Dec 2019 22:51:31 +0000
Message-ID: <75897.rc359608996@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#discussion_r359608996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitor/default.nix b/pkgs/applications/misc/monitor/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pantheon.wingpanel
> +    libgee
> +    libgtop
> +    libwnck3
> +    libxml2
> +  ];
> +
> +  PKG_CONFIG_WINGPANEL_2_0_INDICATORSDIR = "${placeholder "out"}/lib/wingpanel";

```suggestion
```

I've created this PR to eliminate this issue https://github.com/stsdc/monitor/pull/141. Can you fetch the patches?
