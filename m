From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blugon: init at 1.11.4
Date: Sun, 17 Nov 2019 18:26:00 +0000
Message-ID: <73476.rc347151207@nixpkgs.nixlore.dev>
In-Reply-To: <73476.rc347137104@nixpkgs.nixlore.dev>
References: <73476@nixpkgs.nixlore.dev> <73476.rc347137104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73476#discussion_r347151207
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blugon/default.nix b/pkgs/applications/misc/blugon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "blugon";
> +  version = "1.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "jumper149";
> +    repo = "blugon";
> +    rev = "c53b47eac7f9b23adeb62f8df10f38ffbc0dd156";

Ok, I should've checked the nixpkgs manual when you said I should use the version tag. Done.
