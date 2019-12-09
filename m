From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:17:37 +0000
Message-ID: <75389.rc355738426@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355738426
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/slim/default.nix b/pkgs/applications/display-managers/slim/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "slim-ng";
> +  version = "1.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxij";
> +    repo = pname;
> +    rev = "b6d77d41eeb796d3788ecab2d02e616c858661e1";

Can we use a tag here?
