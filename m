From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 00:06:02 +0000
Message-ID: <74389.rc351542344@nixpkgs.nixlore.dev>
In-Reply-To: <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351542344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # the package doesn't have any tests.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://pypi.org/project/tesserocr/;
> +    license = licenses.mit;
> +    description = "A simple, Pillow-friendly, wrapper around the tesseract-ocr API for Optical Character Recognition (OCR)";
> +    maintainers = with maintainers; [ mtrsk ];

kinda minor, but most expressions go
```
description
homepage
license
maintainers
```

not super import though
