From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.57.474.gca9c9538-30 -> 1.0.49.125.g72ee7853-111 (downgrade)
Date: Sun, 23 Jul 2017 10:01:19 +0000
Message-ID: <27563.rc128915097@nixpkgs.nixlore.dev>
In-Reply-To: <27563.patch.ef672008e18a@nixpkgs.nixlore.dev>
References: <27563@nixpkgs.nixlore.dev> <27563.patch.ef672008e18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27563#discussion_r128915097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -8,7 +8,7 @@ let
>    # Please update the stable branch!
>    # Latest version number can be found at:
>    # http://repository-origin.spotify.com/pool/non-free/s/spotify-client/

Can you also add a warning to not use the beta versions found there. I think the least upgrade was accidentally because it is non-obvious, that this directory also contain testing releases as well.
