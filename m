From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Mon, 09 Oct 2017 16:39:51 +0000
Message-ID: <30226.rc143520095@nixpkgs.nixlore.dev>
In-Reply-To: <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev> <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#discussion_r143520095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypcap/default.nix b/pkgs/development/python-modules/pypcap/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, pkgs, buildPythonPackage, fetchPypi, isPy3k, libpcap, dpkt }:

`pkgs` is left
