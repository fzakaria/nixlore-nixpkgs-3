From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 03:22:51 +0000
Message-ID: <74389.rc351578491@nixpkgs.nixlore.dev>
In-Reply-To: <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351578491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [ pillow ];
> +
> +  # the package doesn't have any tests.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A simple, Pillow-friendly, wrapper around the tesseract-ocr API for Optical Character Recognition (OCR)";
> +    homepage = https://pypi.org/project/tesserocr/;

Thats just their page on pypi
```suggestion
    homepage = "https://github.com/sirfz/tesserocr";
```
