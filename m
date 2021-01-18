From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Mon, 18 Jan 2021 00:17:39 +0000
Message-ID: <83579.rc559262088@nixpkgs.nixlore.dev>
In-Reply-To: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r559262088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp -r bin/wolf-spectrum-vst.so $out/lib/vst/
> +    cp -r bin/wolf-spectrum        $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/pdesaulniers/wolf-spectrum";
> +    description = "Real-time 2D spectrogram plugin (LV2, VST and Jack)";
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
