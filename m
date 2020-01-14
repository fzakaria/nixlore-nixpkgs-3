From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Re-revert "awscli: Get rid of runtime -dev dependencies""
Date: Tue, 14 Jan 2020 15:37:46 +0000
Message-ID: <77686.rc366409206@nixpkgs.nixlore.dev>
In-Reply-To: <77686.patch.76af9e8438cc@nixpkgs.nixlore.dev>
References: <77686@nixpkgs.nixlore.dev> <77686.patch.76af9e8438cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77686#discussion_r366409206
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      sha256 = "6efc926738a3cd576c2a79725fed9afde92378aa5c6a957e3af010cb019fac9d";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  foo = 1;

wrong?
