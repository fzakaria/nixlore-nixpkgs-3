From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 09:03:17 +0000
Message-ID: <35083.rc168944222@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944222
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16241,6 +16272,24 @@ in {
> [...]
> +      inherit pname version;
> +      sha256 = "1m9ln8k9v7dfbh1i81225hx5mdsh8mpf9g7r4wpbfmiyfcs7dgzx";
> +    };
> +
> +    meta = {
> +      description = "A QR code generator written purely in Python with SVG, EPS, PNG and terminal output";
> +      home = "https://pypi.python.org/pypi/PyQRCode/";
> +      license = "bsd";

Which of the BSDs? Please use an attribute from https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix
