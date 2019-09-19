From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmid: init at 0.6.8
Date: Thu, 19 Sep 2019 12:27:06 +0000
Message-ID: <69084.rc326145021@nixpkgs.nixlore.dev>
In-Reply-To: <69084.rc326134021@nixpkgs.nixlore.dev>
References: <69084@nixpkgs.nixlore.dev> <69084.rc326134021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69084#discussion_r326145021
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/osmid/default.nix b/pkgs/applications/audio/osmid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, alsaLib
> +, libX11
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "osmid";

Thanks @alexarice... somehow my eyes glazed over that one :+1:
