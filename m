From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q: init at 1.7.1
Date: Mon, 22 Jul 2019 08:34:49 +0000
Message-ID: <64785.rc305729204@nixpkgs.nixlore.dev>
In-Reply-To: <64785.rc305726243@nixpkgs.nixlore.dev>
References: <64785@nixpkgs.nixlore.dev> <64785.rc305726243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64785#discussion_r305729204
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/q/default.nix b/pkgs/tools/misc/q/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, fetchFromGitHub, python2 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "q";

Where is this policy stated? There seemt o be other packages (eg. `j`) with single letter names.
