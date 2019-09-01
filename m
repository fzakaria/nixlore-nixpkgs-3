From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pikepdf: 1.1.0 -> 1.6.2, pybind11: 2.2.4 -> 2.3.0
Date: Sun, 01 Sep 2019 04:28:03 +0000
Message-ID: <67853.rc319743234@nixpkgs.nixlore.dev>
In-Reply-To: <67853.patch.a1349065d6db@nixpkgs.nixlore.dev>
References: <67853@nixpkgs.nixlore.dev> <67853.patch.a1349065d6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67853#discussion_r319743234
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -22,12 +22,12 @@
>  
>  buildPythonPackage rec {
>    pname = "pikepdf";
> -  version = "1.1.0";
> +  version = "1.6.2";

Hmm, I wondering if the other changes that landed with this were out of date...
