From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Mon, 15 Oct 2018 17:40:39 +0000
Message-ID: <43470.rc225255446@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc225239411@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc225239411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r225255446
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/themes/default.nix b/pkgs/games/dwarf-fortress/themes/default.nix
> @@ -1,4 +1,4 @@
> -{lib, fetchFromGitHub}:
> +{lib, fetchFromGitHub, ...}:

Not sure, was there previously. Can remove it.

Edit: NVM, I added it. Will still remove it. :-)
