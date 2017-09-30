From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.MechanicalSoup: 0.4.0 -> 0.7.0
Date: Sat, 30 Sep 2017 10:40:07 +0000
Message-ID: <29819.rc142003580@nixpkgs.nixlore.dev>
In-Reply-To: <29819.patch.4b8aa5bd4c3d@nixpkgs.nixlore.dev>
References: <29819@nixpkgs.nixlore.dev> <29819.patch.4b8aa5bd4c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29819#discussion_r142003580
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11668,11 +11668,11 @@ in {
>  
>    MechanicalSoup = buildPythonPackage rec {

can you move this expression to `python-modules/MechanicalSoup/default.nix`
