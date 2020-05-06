From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 10:53:24 +0000
Message-ID: <86943.rc420702117@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc420625027@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc420625027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420702117
X-GitHub-Login: ObserverOfTime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "betterdiscordctl";
> +  version = "1.6.1";

I pushed the release.
