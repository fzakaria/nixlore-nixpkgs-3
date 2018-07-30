From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors: init at r2.1
Date: Mon, 30 Jul 2018 00:11:23 +0000
Message-ID: <44208.rc205992814@nixpkgs.nixlore.dev>
In-Reply-To: <44208.rc205990626@nixpkgs.nixlore.dev>
References: <44208@nixpkgs.nixlore.dev> <44208.rc205990626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44208#discussion_r205992814
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/capitaine-cursors/default.nix b/pkgs/data/icons/capitaine-cursors/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, fetchFromGitHub
> +, srcRepo ? false, inkscape ? null, xcursorgen ? null}:

Oh alright, just put that option since there was a prebuilt theme in `dist/`
