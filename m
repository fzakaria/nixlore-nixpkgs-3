From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megahit: init at 1.1.4
Date: Sat, 30 Mar 2019 10:46:24 +0000
Message-ID: <58541.rc270621116@nixpkgs.nixlore.dev>
In-Reply-To: <58541.patch.bf4845195905@nixpkgs.nixlore.dev>
References: <58541@nixpkgs.nixlore.dev> <58541.patch.bf4845195905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58541#discussion_r270621116
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/megahit/default.nix b/pkgs/applications/science/biology/megahit/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  name    = "megahit-${version}";
> +  version = "1.1.3";

There is already version 1.1.4 out.
