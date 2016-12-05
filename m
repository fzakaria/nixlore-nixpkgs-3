From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add awslogs
Date: Mon, 05 Dec 2016 12:54:50 +0000
Message-ID: <20921.rc90858499@nixpkgs.nixlore.dev>
In-Reply-To: <20921.patch.f1ead25d0d16@nixpkgs.nixlore.dev>
References: <20921@nixpkgs.nixlore.dev> <20921.patch.f1ead25d0d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20921#discussion_r90858499
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1544,10 +1544,10 @@ in {
>  
>    awslogs = buildPythonPackage rec {
>      name = "awslogs-${version}";
> -    version = "0.5";
> +    version = "0.7";
>      src = pkgs.fetchurl {

fetchFromGithub is prefered here.
