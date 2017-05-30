From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.future: 0.15.2 -> 0.16.0
Date: Tue, 30 May 2017 10:23:44 +0000
Message-ID: <26220.rc119062951@nixpkgs.nixlore.dev>
In-Reply-To: <26220.patch.e6b65c04fa97@nixpkgs.nixlore.dev>
References: <26220@nixpkgs.nixlore.dev> <26220.patch.e6b65c04fa97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26220#discussion_r119062951
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future/default.nix b/pkgs/development/python-modules/future/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, pkgs

don't pass in the whole package set, instead, use individual packages
