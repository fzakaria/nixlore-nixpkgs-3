From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Fri, 23 Nov 2018 23:08:50 +0000
Message-ID: <50911.rc236025383@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r236025383
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    pam
> +    curl
> +    libX11 libXScrnSaver libGL libpulseaudio libXrandr
> +    libXext libXcursor libXinerama libXi libuuid libv4l
> +    libxkbfile libXv zlib libXmu libXtst libXdamage
> +    libXfixes libXrender
> +    libjpeg_original_fix
> +];

```suggestion
  ];
```
