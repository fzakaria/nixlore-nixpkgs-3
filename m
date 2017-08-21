From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch: 0.1.12 -> 0.2.0
Date: Mon, 21 Aug 2017 11:45:33 +0000
Message-ID: <28386.rc134211448@nixpkgs.nixlore.dev>
In-Reply-To: <28386.rc134130998@nixpkgs.nixlore.dev>
References: <28386@nixpkgs.nixlore.dev> <28386.rc134130998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28386#discussion_r134211448
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27064,6 +27064,28 @@ EOF
> [...]
> +  torchvision = buildPythonPackage rec {
> +    version = "0.1.9";
> +    pname   = "torchvision";
> +    name    = "${pname}-${version}";
> +
> +    format = "wheel";
> +
> +    src = pkgs.fetchurl {

Thanks for the review! Pushed fixes.
