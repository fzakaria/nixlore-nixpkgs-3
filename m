From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alsa-lib: 1.1.9 -> 1.2.2 and new alsa conf packages
Date: Sun, 29 Mar 2020 18:42:37 +0000
Message-ID: <83155.rc399836556@nixpkgs.nixlore.dev>
In-Reply-To: <83155.rc399703070@nixpkgs.nixlore.dev>
References: <83155@nixpkgs.nixlore.dev> <83155.rc399703070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83155#discussion_r399836556
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-topology-conf/default.nix b/pkgs/os-specific/linux/alsa-topology-conf/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    mkdir -p $out/share/alsa
> +    cp -r topology $out/share/alsa
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

I was not sure if I should fill myself. But I will give it a try.
