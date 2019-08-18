From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sun, 18 Aug 2019 11:19:42 +0000
Message-ID: <66730.rc314980598@nixpkgs.nixlore.dev>
In-Reply-To: <66730.rc314929797@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.rc314929797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314980598
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig, libiconv, darwin }:

Well I think I've adequately derailed this PR just about enough. Sorry @bbigras I didn't mean to use your PR to try and set new `darwin` policy... especially since I've never used the platform!

For future reference it would be nice to know if there is a preferred style. That should probably be a decision left up to people like @matthewbauer and @LnL7, with input from people like @lilyball.
