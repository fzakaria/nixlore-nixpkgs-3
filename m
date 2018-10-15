From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Mon, 15 Oct 2018 07:55:20 +0000
Message-ID: <47987.rc225068059@nixpkgs.nixlore.dev>
In-Reply-To: <47987.rc225061458@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev> <47987.rc225061458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#discussion_r225068059
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [
> +    makeWrapper pkgconfig cmake qtbase cairo pixman boost cups fontconfig
> +    freetype hunspell libjpeg libtiff libxml2 lcms2 podofo poppler
> +    poppler_data python2 pythonEnv harfbuzz qtimageformats qttools

I fixed it and rebased to master. It starts building, so I'd say it looks good.
