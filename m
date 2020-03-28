From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sat, 28 Mar 2020 23:34:36 +0000
Message-ID: <82860.rc399722531@nixpkgs.nixlore.dev>
In-Reply-To: <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399722531
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, gtk3, pkg-config }:
> +
> +stdenv.mkDerivation {
> +  pname = "flips";
> +  version = "1.31";

I only briefly looked at the site but I'm wondering where this version comes from.
