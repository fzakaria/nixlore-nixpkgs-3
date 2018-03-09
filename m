From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 20:30:19 +0000
Message-ID: <36274.rc173559833@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173549366@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173549366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173559833
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  #   packages = pkgs; [ firefox thunderbird qtox ];
> +  #
> +  #   # You probably want it to play sound via ALSA
> +  #   extraGroups = [ "audio" ];
> +  #   # but you probably don't want to give it direct DRI access
> +  #   # since OpenGL video drivers are pretty buggy and giving DRI
> +  #   # access to WebGL might not be the best of ideas.
> +  #   #          ++ [ "video" ];

And how _not_ to give DRI access to a user even when logged in?
