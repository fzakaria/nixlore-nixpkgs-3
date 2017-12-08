From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.47-1 -> 0.48-0
Date: Fri, 08 Dec 2017 20:18:07 +0000
Message-ID: <32467.rc155866751@nixpkgs.nixlore.dev>
In-Reply-To: <32467.rc155865850@nixpkgs.nixlore.dev>
References: <32467@nixpkgs.nixlore.dev> <32467.rc155865850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32467#discussion_r155866751
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
> @@ -1,30 +1,31 @@
> [...]
>      --enable-jack
> +    --enable-fftw
>      --disable-portaudio
> +
>    '';
>  
> +  # https://github.com/pure-data/pure-data/issues/188
> +  # --disable-oss

yes it is.
