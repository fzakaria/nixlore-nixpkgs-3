From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 04:29:36 +0000
Message-ID: <53861.rc247333731@nixpkgs.nixlore.dev>
In-Reply-To: <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev> <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#discussion_r247333731
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, python2Packages }:
> +
> +python2Packages.buildPythonApplication rec {
> +  pname = "nicotineplus";

I think a more appropriate name would be `nicotine-plus` after looking over common names of this package at https://repology.org/metapackage/nicotine+/versions.

Also change the attribute name in `all-packages.nix` to `nicotine-plus` and in the commit message.
