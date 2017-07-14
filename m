From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 16:54:44 +0000
Message-ID: <27379.rc127500764@nixpkgs.nixlore.dev>
In-Reply-To: <27379.patch.a9ab6fd782bd@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.patch.a9ab6fd782bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127500764
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  stdenv, lib, pkgs,

@FRidh meant, instead of using `pkgs` here, use `libdiscid` here.
