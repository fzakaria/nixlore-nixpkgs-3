From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: init at 0.7.6
Date: Mon, 23 Sep 2019 22:30:49 +0000
Message-ID: <60336.rc327357719@nixpkgs.nixlore.dev>
In-Reply-To: <60336.patch.9a966071d7e0@nixpkgs.nixlore.dev>
References: <60336@nixpkgs.nixlore.dev> <60336.patch.9a966071d7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60336#discussion_r327357719
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
> @@ -0,0 +1,57 @@
> +{ stdenv, lib, coursier, jdk, jre, python, makeWrapper }:

`python` doesn't appear to be used. Is it meant to be here?
