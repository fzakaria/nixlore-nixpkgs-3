From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Thu, 20 Apr 2017 21:09:58 +0000
Message-ID: <25040.rc112561671@nixpkgs.nixlore.dev>
In-Reply-To: <25040.rc112551653@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev> <25040.rc112551653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#discussion_r112561671
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23178,7 +23180,6 @@ in {
>    runsnakerun = buildPythonPackage rec {
>      name = "runsnakerun-2.0.4";
>  
> -

yes there was an extra empty line…
