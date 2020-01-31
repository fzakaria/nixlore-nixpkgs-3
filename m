From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Fri, 31 Jan 2020 08:17:15 +0000
Message-ID: <78556.rc373359296@nixpkgs.nixlore.dev>
In-Reply-To: <78556.rc373256538@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.rc373256538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r373359296
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
> @@ -3,10 +3,7 @@
>    pkgs ? import ../.. { inherit system config; }
>  }:
>  
> -with import ../lib/testing.nix { inherit system pkgs; };
> -
> -# Test ensures buildbot master comes up correctly and workers can connect


Done
