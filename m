From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.9.5 -> 0.10.0
Date: Tue, 22 Oct 2019 23:23:00 +0000
Message-ID: <71699.rc337791473@nixpkgs.nixlore.dev>
In-Reply-To: <71699.rc337671865@nixpkgs.nixlore.dev>
References: <71699@nixpkgs.nixlore.dev> <71699.rc337671865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71699#discussion_r337791473
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGo112Package, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGo112Package rec {

As a specific override for this package? Or?
