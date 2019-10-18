From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pstreams library
Date: Fri, 18 Oct 2019 12:22:54 +0000
Message-ID: <71320.rc336462964@nixpkgs.nixlore.dev>
In-Reply-To: <71320.rc336448842@nixpkgs.nixlore.dev>
References: <71320@nixpkgs.nixlore.dev> <71320.rc336448842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71320#discussion_r336462964
X-GitHub-Login: c0bw3b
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

Even better to stick to the stable release `1.0.1`.
The only commit that comes after doesn't seem vital and may even break programs depending on `pstreams`
