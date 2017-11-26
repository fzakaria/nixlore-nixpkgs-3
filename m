From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:50:37 +0000
Message-ID: <32053.rc153059413@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.6243fad1c2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153059413
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pycrypto
> +    zlib
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/pmaupin/pdfrw;
> +    description = "Python library and utility that reads and writes PDF files.";
> +    license = lib.licenses.mit;

Same here, could be simplified.
