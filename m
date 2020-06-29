From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] summon: init at 0.8.2
Date: Mon, 29 Jun 2020 15:15:06 +0000
Message-ID: <87969.rc447048877@nixpkgs.nixlore.dev>
In-Reply-To: <87969.patch.eace830aa373@nixpkgs.nixlore.dev>
References: <87969@nixpkgs.nixlore.dev> <87969.patch.eace830aa373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87969#discussion_r447048877
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/summon/default.nix b/pkgs/development/tools/summon/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, lib, patchResolver ? true }:
> +
> +with stdenv.lib;
> +
> +buildGoModule rec {
> +  pname = "summon";
> +  version = "0.8.1";

Version 0.8.2 is available upstream:
https://github.com/cyberark/summon/releases/tag/v0.8.2
