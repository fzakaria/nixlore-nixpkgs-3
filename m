From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cetch: init at 071796f
Date: Wed, 16 Oct 2019 21:23:42 +0000
Message-ID: <71265.rc335715737@nixpkgs.nixlore.dev>
In-Reply-To: <71265.patch.ee11fd7abaa1@nixpkgs.nixlore.dev>
References: <71265@nixpkgs.nixlore.dev> <71265.patch.ee11fd7abaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71265#discussion_r335715737
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cetch/default.nix b/pkgs/tools/misc/cetch/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, writeText, conf ? null }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "cetch";
> +  version = "071796fab4850034f1f45e687021d7ff05d8302a";

Use dates here to make it more human readable
