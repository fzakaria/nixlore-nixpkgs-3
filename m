From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysaml2: fix tests
Date: Tue, 11 Feb 2020 20:53:08 +0000
Message-ID: <79779.rc377891664@nixpkgs.nixlore.dev>
In-Reply-To: <79779.rc377398297@nixpkgs.nixlore.dev>
References: <79779@nixpkgs.nixlore.dev> <79779.rc377398297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79779#discussion_r377891664
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -27,6 +28,11 @@ buildPythonPackage rec {
>        src = ./hardcode-xmlsec1-path.patch;
>        inherit xmlsec;
>      })
> +    (fetchpatch {

Yes of course - done.
