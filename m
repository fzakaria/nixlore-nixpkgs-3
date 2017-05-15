From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 06:33:56 +0000
Message-ID: <25791.rc116418286@nixpkgs.nixlore.dev>
In-Reply-To: <25791.r38037045@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev> <25791.r38037045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#discussion_r116418286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy.nix b/pkgs/development/python-modules/ftfy.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pytest
> +, python
> +}:
> +buildPythonPackage rec {
> +  name = "ftfy-${version}";
> +  version = "4.4.2";
> +
> +  src = fetchurl {

fetchPypi
