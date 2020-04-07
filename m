From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fparser: init at 4.5.1
Date: Tue, 07 Apr 2020 19:20:28 +0000
Message-ID: <84654.rc405054206@nixpkgs.nixlore.dev>
In-Reply-To: <84654.patch.c9f63b192ea8@nixpkgs.nixlore.dev>
References: <84654@nixpkgs.nixlore.dev> <84654.patch.c9f63b192ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84654#discussion_r405054206
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fparser/default.nix b/pkgs/applications/science/electronics/fparser/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fparser";
> +  version = "4.5.1";

how is this determined? upstream doesn't have any releases
https://github.com/thliebig/fparser/releases
