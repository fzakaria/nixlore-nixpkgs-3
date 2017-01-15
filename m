From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Couchpotato: init at 3.0.1 + couchpotato module
Date: Sun, 15 Jan 2017 16:46:12 +0000
Message-ID: <21907.rc96141823@nixpkgs.nixlore.dev>
In-Reply-To: <21907.rc96141805@nixpkgs.nixlore.dev>
References: <21907@nixpkgs.nixlore.dev> <21907.rc96141805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21907#discussion_r96141823
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/couchpotato/default.nix b/pkgs/servers/couchpotato/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, pythonPackages, pkgs, lib, ... }:

stdenv isn't needed either, nor are the dots.
