From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 17:54:15 +0000
Message-ID: <46844.rc218532979@nixpkgs.nixlore.dev>
In-Reply-To: <46844.rc218521446@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.rc218521446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r218532979
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libuuid
> +    pkgconfig
> +    sane-backends
> +    podofo
> +    libjpeg
> +    djvulibre
> +    tesseract
> +    poppler.dev

thought it would diminish closure size ? or is nixpkgs smart enough to not require this ?
