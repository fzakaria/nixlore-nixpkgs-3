From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sun, 24 Feb 2019 18:36:13 +0000
Message-ID: <44911.rc259634084@nixpkgs.nixlore.dev>
In-Reply-To: <44911.rc259634064@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.rc259634064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r259634084
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,25 @@
> +{stdenv, pkgconfig, fetchFromGitHub, cmake, dyncall, nanomsg, boxfort, csptr, libgit2} :
> +
> +stdenv.mkDerivation {
> +  name = "criterion-2.3.2";

FYI, 2.3.3 is out now. It's not a requirement that you have it at the latest version to get this merged though.
