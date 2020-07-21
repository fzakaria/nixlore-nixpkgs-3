From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Tue, 21 Jul 2020 11:19:15 +0000
Message-ID: <85398.rc458021640@nixpkgs.nixlore.dev>
In-Reply-To: <85398.rc457664980@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev> <85398.rc457664980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#discussion_r458021640
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g933-utils-unstable/default.nix b/pkgs/tools/misc/g933-utils-unstable/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, udev, pkgconfig }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "g933-utils-unstable";
> +  version = "2019-08-04";

Pushed again, changed the name-folder-pr :+1:
