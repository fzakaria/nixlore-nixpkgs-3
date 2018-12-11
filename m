From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Go cleanup: use buildGoPackage whenever possible
Date: Tue, 11 Dec 2018 18:33:26 +0000
Message-ID: <51876.rc240737851@nixpkgs.nixlore.dev>
In-Reply-To: <51876.patch.56fdf7a29620@nixpkgs.nixlore.dev>
References: <51876@nixpkgs.nixlore.dev> <51876.patch.56fdf7a29620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51876#discussion_r240737851
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/acbuild/default.nix b/pkgs/applications/misc/acbuild/default.nix
> @@ -1,37 +0,0 @@
> -{ stdenv, go, fetchFromGitHub }:

cc @dgonyeo regarding removal.
