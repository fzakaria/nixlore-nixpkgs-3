From: "MtP76" <MtP76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Thu, 08 Mar 2018 20:39:20 +0000
Message-ID: <35545.rc173283673@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc172683937@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc172683937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r173283673
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libtiff
> +    libjpeg
> +    fftw
> +    exiv2
> +    lensfun

Done
