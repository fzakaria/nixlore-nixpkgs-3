From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Mon, 26 Nov 2018 05:35:52 +0000
Message-ID: <50911.rc236126611@nixpkgs.nixlore.dev>
In-Reply-To: <50911.rc235748208@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.rc235748208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r236126611
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    SDL
> +    ffmpeg-full
> +    sqlite
> +    openssl_1_1_0
> +    openh264
> +    pam
> +    curl
> +    libX11 libXScrnSaver libGL libpulseaudio libXrandr libXext libXcursor libXinerama libXi libuuid libv4l libxkbfile libXv zlib libXmu libXtst libXdamage libXfixes libXrender

As a short question adding this led to  
> is not supported on ‘x86_64-unknown-linux-gnu’, refusing to evaluate
How would I work around it i could not find documentation on this
