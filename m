From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graylog: minor fixes, add test
Date: Tue, 09 Jul 2019 22:09:51 +0000
Message-ID: <64463.rc301815118@nixpkgs.nixlore.dev>
In-Reply-To: <64463.rc301798895@nixpkgs.nixlore.dev>
References: <64463@nixpkgs.nixlore.dev> <64463.rc301798895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64463#discussion_r301815118
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
> @@ -1,19 +1,17 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    name = "SystemdJournal2Gelf-${version}";

Fixed, thanks!
