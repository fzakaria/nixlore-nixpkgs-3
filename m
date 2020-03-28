From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alsa-lib: 1.1.9 -> 1.2.2 and new alsa conf packages
Date: Sat, 28 Mar 2020 19:58:15 +0000
Message-ID: <83155.rc399703062@nixpkgs.nixlore.dev>
In-Reply-To: <83155.patch.4acda90e5aca@nixpkgs.nixlore.dev>
References: <83155@nixpkgs.nixlore.dev> <83155.patch.4acda90e5aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83155#discussion_r399703062
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-ucm-conf/default.nix b/pkgs/os-specific/linux/alsa-ucm-conf/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    mkdir -p $out/share/alsa
> +    cp -r ucm ucm2 $out/share/alsa
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

Also no maintainer.
