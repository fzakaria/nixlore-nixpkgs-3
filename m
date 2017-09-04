From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:54:29 +0000
Message-ID: <28947.rc136754165@nixpkgs.nixlore.dev>
In-Reply-To: <28947.patch.53e8fb9b5e7d@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev> <28947.patch.53e8fb9b5e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#discussion_r136754165
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -680,15 +680,15 @@ in {
>  
>    attrs = buildPythonPackage (rec {

could you move this to a separate expression
