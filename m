From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pafy: 0.5.2 -> 0.5.3.1
Date: Wed, 20 Sep 2017 09:41:12 +0000
Message-ID: <29588.rc139922289@nixpkgs.nixlore.dev>
In-Reply-To: <29588.patch.a1cd53c0394b@nixpkgs.nixlore.dev>
References: <29588@nixpkgs.nixlore.dev> <29588.patch.a1cd53c0394b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29588#discussion_r139922289
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -25835,11 +25835,11 @@ EOF
>  
>    pafy = buildPythonPackage rec {

can you move this expression to `python-modules/pafy/default.nix` and use `fetchPypi`
