From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] behdad-fonts: init at v0.0.3
Date: Sat, 30 Mar 2019 01:21:37 +0000
Message-ID: <58497.rc270607654@nixpkgs.nixlore.dev>
In-Reply-To: <58497.patch.e1a6b53e2964@nixpkgs.nixlore.dev>
References: <58497@nixpkgs.nixlore.dev> <58497.patch.e1a6b53e2964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58497#discussion_r270607654
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/behdad-fonts/default.nix b/pkgs/data/fonts/behdad-fonts/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "behdad-fonts";

Use `pname` instead of `name`.
