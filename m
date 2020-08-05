From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csxcad: init at 0.6.2
Date: Wed, 05 Aug 2020 23:41:53 +0000
Message-ID: <84644.rc466063355@nixpkgs.nixlore.dev>
In-Reply-To: <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
References: <84644@nixpkgs.nixlore.dev> <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84644#discussion_r466063355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "csxcad";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "thliebig";
> +    repo = "CSXCAD";
> +    rev = "ef6e40931dbd80e0959f37c8e9614c437bf7e518";

this doesnt seem to align with the official 0.6.2 release.
