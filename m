From: "arthurl" <arthurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pstreams library
Date: Sat, 19 Oct 2019 09:46:09 +0000
Message-ID: <71320.rc336730246@nixpkgs.nixlore.dev>
In-Reply-To: <71320.rc336448842@nixpkgs.nixlore.dev>
References: <71320@nixpkgs.nixlore.dev> <71320.rc336448842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71320#discussion_r336730246
X-GitHub-Login: arthurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pstreams/default.nix b/pkgs/development/libraries/pstreams/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv
> +, fetchgit
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "PStreams";
> +  version = "d21afef311be496e6495a5e2103eec7a53ecb817";

Good point. The other commits apart from the last one that you've already mentioned are all testing related. Not much point moving beyond 1.0.1.
