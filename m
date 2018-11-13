From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Tue, 13 Nov 2018 04:30:01 +0000
Message-ID: <50257.rc232894335@nixpkgs.nixlore.dev>
In-Reply-To: <50257.patch.2167b4e1bf54@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev> <50257.patch.2167b4e1bf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#discussion_r232894335
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
> @@ -0,0 +1,53 @@
> +{ fetchFromGitHub, fetchurl, lib, python3Packages
> +, coreVersion ? "1.13.3"

Maybe a comment explaining this?
