From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: init at 2.1
Date: Thu, 29 Nov 2018 19:44:22 +0000
Message-ID: <51244.rc237632725@nixpkgs.nixlore.dev>
In-Reply-To: <51244.patch.3f806a0ae7f0@nixpkgs.nixlore.dev>
References: <51244@nixpkgs.nixlore.dev> <51244.patch.3f806a0ae7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51244#discussion_r237632725
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "12sx2alidfba07v281jrvr5dxxsalp263x92lag6r9swj5nbbgn2";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ freeimage ];
> +
> +  meta = with stdenv.lib; {

Also give `meta.homepage`
