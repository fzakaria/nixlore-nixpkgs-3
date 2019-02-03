From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Sun, 03 Feb 2019 05:21:23 +0000
Message-ID: <50257.rc253287897@nixpkgs.nixlore.dev>
In-Reply-To: <50257.rc232894335@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev> <50257.rc232894335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#discussion_r253287897
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
> @@ -0,0 +1,53 @@
> +{ fetchFromGitHub, fetchurl, lib, python3Packages
> +, coreVersion ? "1.13.3"

Done
