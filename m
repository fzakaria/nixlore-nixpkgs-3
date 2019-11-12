From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Tue, 12 Nov 2019 00:56:37 +0000
Message-ID: <71212.rc344974977@nixpkgs.nixlore.dev>
In-Reply-To: <71212.rc344972673@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev> <71212.rc344972673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#discussion_r344974977
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3/flashback.nix b/nixos/tests/gnome3/flashback.nix
> @@ -0,0 +1,98 @@
> +# GNOME Flashback Terminal tests for various custom sessions.

Yeah, they pretty much test if a terminal shows up.
Btw, I've pretty much rewritten this entirely locally. Though there's issues with the python testing driver and other ports preventing me from re-PRing it.
