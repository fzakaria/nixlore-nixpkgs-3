From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: init at 20191008
Date: Tue, 08 Oct 2019 16:50:13 +0000
Message-ID: <70750.rc332621256@nixpkgs.nixlore.dev>
In-Reply-To: <70750.rc332596296@nixpkgs.nixlore.dev>
References: <70750@nixpkgs.nixlore.dev> <70750.rc332596296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70750#discussion_r332621256
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/obs/obs-plugins/wlrobs/bin/64bit
> +    cp ./libwlrobs.so $out/share/obs/obs-plugins/wlrobs/bin/64bit/
> +  '';
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "an obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";

Thanks!
