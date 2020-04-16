From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.alcotest:_0.8.5_=E2=86=92_1.0.1?=
Date: Thu, 16 Apr 2020 07:07:18 +0000
Message-ID: <85194.rc409327971@nixpkgs.nixlore.dev>
In-Reply-To: <85194.rc408047640@nixpkgs.nixlore.dev>
References: <85194@nixpkgs.nixlore.dev> <85194.rc408047640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85194#discussion_r409327971
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/digestif/default.nix b/pkgs/development/ocaml-modules/digestif/default.nix
> @@ -12,6 +12,9 @@ buildDunePackage rec {
>      sha256 = "09g4zngqiw97cljv8ds4m063wcxz3y7c7vzaprsbpjzi0ja5jdcy";
>    };
>  
> +  # Fix tests with alcotest ≥ 1
> +  patches = [ ./test_conv_ml.patch ];

Done.
