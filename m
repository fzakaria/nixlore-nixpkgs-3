From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.Pyro4: new package (at version 4.74)
Date: Sun, 28 Oct 2018 20:35:23 +0000
Message-ID: <49351.rc228764025@nixpkgs.nixlore.dev>
In-Reply-To: <49351.patch.b7201c5c69c8@nixpkgs.nixlore.dev>
References: <49351@nixpkgs.nixlore.dev> <49351.patch.b7201c5c69c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49351#discussion_r228764025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4684,6 +4684,12 @@ in {
>  
>    Pyro = callPackage ../development/python-modules/pyro { };

How about removing the old version then?
