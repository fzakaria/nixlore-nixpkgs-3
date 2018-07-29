From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors: init at r2.1
Date: Sun, 29 Jul 2018 23:07:35 +0000
Message-ID: <44208.rc205990626@nixpkgs.nixlore.dev>
In-Reply-To: <44208.patch.c31c96384efa@nixpkgs.nixlore.dev>
References: <44208@nixpkgs.nixlore.dev> <44208.patch.c31c96384efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44208#discussion_r205990626
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/capitaine-cursors/default.nix b/pkgs/data/icons/capitaine-cursors/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, fetchFromGitHub
> +, srcRepo ? false, inkscape ? null, xcursorgen ? null}:

I think this should always be true.
