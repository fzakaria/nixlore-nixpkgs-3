From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wooting: init wootility, wooting-udev-rules and module
Date: Thu, 19 Dec 2019 15:42:27 +0000
Message-ID: <75940.rc359926620@nixpkgs.nixlore.dev>
In-Reply-To: <75940.patch.4a0819805a6e@nixpkgs.nixlore.dev>
References: <75940@nixpkgs.nixlore.dev> <75940.patch.4a0819805a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75940#discussion_r359926620
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-udev-rules/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wooting-udev-rules";
> +  version = "20190601";
> +
> +  src = [ ./wooting.rules ];

It would be nice to have an external url for this that would be updated when for instance a new model is released.
