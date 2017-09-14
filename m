From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pomegranate: init at 0.7.7
Date: Thu, 14 Sep 2017 07:21:55 +0000
Message-ID: <29338.rc138814555@nixpkgs.nixlore.dev>
In-Reply-To: <29338.patch.58af526c962a@nixpkgs.nixlore.dev>
References: <29338@nixpkgs.nixlore.dev> <29338.patch.58af526c962a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29338#discussion_r138814555
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, pythonPackages, fetchFromGitHub }:

Separate parameters are required, not a single package set.
