From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: 20180923->20181215
Date: Sun, 23 Dec 2018 21:13:43 +0000
Message-ID: <52531.rc243775970@nixpkgs.nixlore.dev>
In-Reply-To: <52531.rc243018048@nixpkgs.nixlore.dev>
References: <52531@nixpkgs.nixlore.dev> <52531.rc243018048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52531#discussion_r243775970
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
> @@ -5,7 +5,7 @@
>  
>  stdenv.mkDerivation rec {
>    name = "openra-${version}";

OK, although this has nothing to do with the topic of this PR, nor my original commit, I didn't change this line, after all. But, I suppose might as well incorporate as many minor improvements as possible in this PR while we're at it.
