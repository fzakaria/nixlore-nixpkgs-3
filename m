From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoist-electron: init at 1.19
Date: Mon, 03 Feb 2020 18:42:47 +0000
Message-ID: <79167.rc374272421@nixpkgs.nixlore.dev>
In-Reply-To: <79167.rc374265972@nixpkgs.nixlore.dev>
References: <79167@nixpkgs.nixlore.dev> <79167.rc374265972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79167#discussion_r374272421
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, lib, fetchurl, makeDesktopItem, dpkg, atk, at_spi2_atk, glib, pango, gdk-pixbuf

I'm not sure why, `nix-build` seems to work fine on my end. It produces an output at `/nix/store/gcpfk7bpj4j5z64vj0flz1dp9jk5g1gi-todoist-electron-1.19`.
