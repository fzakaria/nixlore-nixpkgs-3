From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atanks: 6.2 -> 6.5
Date: Thu, 23 Mar 2017 20:14:18 +0000
Message-ID: <24247.rc107772191@nixpkgs.nixlore.dev>
In-Reply-To: <24247.patch.d9119890d4f3@nixpkgs.nixlore.dev>
References: <24247@nixpkgs.nixlore.dev> <24247.patch.d9119890d4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24247#discussion_r107772191
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atanks/default.nix b/pkgs/games/atanks/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace Makefile --replace /usr $out

substituteInPlace is not needed; builds/installs fine without it
