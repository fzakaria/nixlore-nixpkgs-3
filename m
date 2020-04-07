From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csxcad: init at 0.6.2
Date: Tue, 07 Apr 2020 19:17:29 +0000
Message-ID: <84644.rc405052466@nixpkgs.nixlore.dev>
In-Reply-To: <84644.rc405040385@nixpkgs.nixlore.dev>
References: <84644@nixpkgs.nixlore.dev> <84644.rc405040385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84644#discussion_r405052466
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -0,0 +1,36 @@
> +{ fetchFromGitHub, stdenv, cmake
> +, fparser, tinyxml, hdf5, cgal_5, vtk

My mistake. fparser PR [here](https://github.com/NixOS/nixpkgs/pull/84654).
