From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: Fix to contain libbe
Date: Fri, 18 Nov 2016 09:44:13 +0000
Message-ID: <20517.rc88625887@nixpkgs.nixlore.dev>
In-Reply-To: <20517.patch.3d9f145d34ed@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev> <20517.patch.3d9f145d34ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517#discussion_r88625887
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bugseverywhere/default.nix b/pkgs/applications/version-management/bugseverywhere/default.nix
> @@ -1,9 +1,10 @@
> -{ stdenv, pythonPackages, fetchurl }:
> +{ stdenv, pythonPackages, fetchurl, python }:

please don't add `python`, but use instead `pythonPackages.python`.
