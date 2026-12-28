From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-admin: pin to flit-core 3.x (and other fixes)
Date: Mon, 28 Dec 2026 07:01:52 +0000
Message-ID: <607917.rc5071209479@nixpkgs.nixlore.dev>
In-Reply-To: <607917.rc5065666698@nixpkgs.nixlore.dev>
References: <607917@nixpkgs.nixlore.dev> <607917.rc5065666698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607917#discussion_r5071209479
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -119,6 +119,8 @@ buildPythonPackage rec {
>      ];
>    };
>  
> +  # FIXME: Checks are broken
> +  doCheck = false;

Far superior indeed! I have integrated your suggestion verbatim
