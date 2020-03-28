From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Sat, 28 Mar 2020 10:41:59 +0000
Message-ID: <83579.rc399647531@nixpkgs.nixlore.dev>
In-Reply-To: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r399647531
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cp -r bin/wolf-spectrum.lv2    $out/lib/lv2/
> +    #cp -r bin/wolf-spectrum-dssi*  $out/lib/dssi/
> +    cp -r bin/wolf-spectrum-vst.so $out/lib/vst/
> +    cp -r bin/wolf-spectrum        $out/bin/
> +  '';
> +
> +  meta = with pkgs.stdenv.lib; {
> +    homepage = "https://pdesaulniers.github.io/wolf-shaper/";

You might wanna check the homepage, description and maintainer.
