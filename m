From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:03:06 +0000
Message-ID: <65775.rc314965551@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.33aced023eae@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.33aced023eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965551
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hocr-tools/default.nix b/pkgs/development/python-modules/hocr-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # hocr-tools uses a test framework that requires internet access
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ pillow lxml reportlab ];
> +
> +  meta = with stdenv.lib; {
> +    description = "
> +Tools for manipulating and evaluating the hOCR format for representing multi-lingual OCR results by embedding them into HTML";

Can we make this shorter?
