From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sun, 30 Dec 2018 00:49:51 +0000
Message-ID: <52989.rc244521731@nixpkgs.nixlore.dev>
In-Reply-To: <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244521731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -15,9 +15,9 @@ let
>      genericName = "frogatto";
>      categories = "Application;Game;ArcadeGame;";
>    };
> +  version = "unstable-2018-12-18";

:+1:  Yeah I don't think `buildEnv` is set up yet too care about `pname` and `version`.
