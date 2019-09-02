From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: update tensorflow for 1.14
Date: Mon, 02 Sep 2019 15:59:54 +0000
Message-ID: <67952.rc320008558@nixpkgs.nixlore.dev>
In-Reply-To: <67952.patch.5133e63b057c@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev> <67952.patch.5133e63b057c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952#discussion_r320008558
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/tensorflow-packages.nix b/pkgs/development/haskell-modules/tensorflow-packages.nix
> @@ -0,0 +1,310 @@
> +{ fetchFromGitHub }:

I was thinking that these tensorflow packages could probably go in the `non-hackage-packages.nix` file (since that is what they are), but if you also add an update script, it might just be easier to keep them in a separate file (so `tensorflow-packages.nix` as you currently have it).
