From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Inginious 0.40
Date: Thu, 23 Nov 2017 15:30:55 +0000
Message-ID: <31975.rc152828245@nixpkgs.nixlore.dev>
In-Reply-To: <31975.patch.4f2c973eac2b@nixpkgs.nixlore.dev>
References: <31975@nixpkgs.nixlore.dev> <31975.patch.4f2c973eac2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31975#discussion_r152828245
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14851,12 +14851,13 @@ in {
>    psd-tools = callPackage ../development/python-modules/psd-tools { };
>  
>    psutil = buildPythonPackage rec {

this bump will require a separate PR
