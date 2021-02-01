From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Mon, 01 Feb 2021 19:01:28 +0000
Message-ID: <83579.rc568067189@nixpkgs.nixlore.dev>
In-Reply-To: <83579.rc561049641@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.rc561049641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r568067189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    #mkdir -p $out/lib/dssi
> +    mkdir -p $out/lib/vst
> +    mkdir -p $out/bin/
> +    cp -r bin/wolf-spectrum.lv2    $out/lib/lv2/
> +    #cp -r bin/wolf-spectrum-dssi*  $out/lib/dssi/

You forgot to remove the comment.
