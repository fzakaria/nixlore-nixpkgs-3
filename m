From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/packagekit: make it not error out + test
Date: Wed, 24 Apr 2019 08:59:09 +0000
Message-ID: <60146.rc278022505@nixpkgs.nixlore.dev>
In-Reply-To: <60146.patch.ab15949f81c8@nixpkgs.nixlore.dev>
References: <60146@nixpkgs.nixlore.dev> <60146.patch.ab15949f81c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60146#discussion_r278022505
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/packagekit.nix b/nixos/tests/packagekit.nix
> @@ -0,0 +1,24 @@
> +import ./make-test.nix ({ pkgs, ... }: {

You need to add this to `all-tests.nix` to use it.
