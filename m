From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pstreams library
Date: Fri, 18 Oct 2019 11:42:14 +0000
Message-ID: <71320.rc336448842@nixpkgs.nixlore.dev>
In-Reply-To: <71320.patch.98b487bd6420@nixpkgs.nixlore.dev>
References: <71320@nixpkgs.nixlore.dev> <71320.patch.98b487bd6420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71320#discussion_r336448842
X-GitHub-Login: multun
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

This version string is way too long. How about `d21afef` or even `1.0.1-d21afef` ?
