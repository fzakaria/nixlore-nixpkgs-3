From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: 0.43.1 -> 0.46.0
Date: Fri, 05 Jul 2019 20:01:08 +0000
Message-ID: <64289.rc300785839@nixpkgs.nixlore.dev>
In-Reply-To: <64289.patch.2aa9b655f487@nixpkgs.nixlore.dev>
References: <64289@nixpkgs.nixlore.dev> <64289.patch.2aa9b655f487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64289#discussion_r300785839
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kallisto/default.nix b/pkgs/applications/science/biology/kallisto/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -  nativeBuildInputs = [ cmake ];
> -  
> +  nativeBuildInputs = [ autoconf cmake ];
> +
>    buildInputs = [ hdf5 zlib ];
>  
>    meta = with stdenv.lib; {
>      description = "kallisto is a program for quantifying abundances of transcripts from RNA-Seq data";

Do you mind making the first letter capital, please?
