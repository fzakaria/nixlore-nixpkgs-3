From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Security Update: pythonPackages.python-gnupg: 0.4.3 -> 0.4.4
Date: Thu, 24 Jan 2019 21:21:33 +0000
Message-ID: <54553.rc250781552@nixpkgs.nixlore.dev>
In-Reply-To: <54553.patch.026ec75df522@nixpkgs.nixlore.dev>
References: <54553@nixpkgs.nixlore.dev> <54553.patch.026ec75df522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54553#discussion_r250781552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
> @@ -3,11 +3,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "2d158dfc6b54927752b945ebe57e6a0c45da27747fa3b9ae66eccc0d2147ac0d";
> +    sha256 = "45daf020b370bda13a1429c859fcdff0b766c0576844211446f9266cae97fb0e";
>    };
>  
>    propagatedBuildInputs = [ gnupg1 ];

It seems this is not needed. Should be removed.
