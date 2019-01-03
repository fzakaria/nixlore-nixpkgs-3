From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 3.7.1.0
Date: Thu, 03 Jan 2019 18:49:13 +0000
Message-ID: <53126.rc245095819@nixpkgs.nixlore.dev>
In-Reply-To: <53126.patch.a71b66fc4c4e@nixpkgs.nixlore.dev>
References: <53126@nixpkgs.nixlore.dev> <53126.patch.a71b66fc4c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53126#discussion_r245095819
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +        --with-cryptopp \
> +        --with-curl \
> +        --with-sodium \
> +        --with-sqlite \
> +        --with-zlib \
> +        --without-freeimage \
> +        --without-termcap \
> +        --without-ffmpeg

...this can then be given as `configureFlags`
