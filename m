From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Thu, 25 Jul 2019 12:53:06 +0000
Message-ID: <65187.rc307279327@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r307279327
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tootstream/default.nix b/pkgs/applications/misc/tootstream/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "0.3.7";
> +  name    = "tootstream-${version}";

This can can use pname as well: `pname = "tootstream";`
