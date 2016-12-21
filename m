From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 12:55:39 +0000
Message-ID: <21321.rc93432910@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93432527@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93432527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93432910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12171,7 +12171,6 @@ in {
>  
>    google_apputils = buildPythonPackage rec {
>      name = "google-apputils-0.4.1";
> -    disabled = isPy3k;

d568cb971be3c1a9f732e2d254baf74dff84fa2a
