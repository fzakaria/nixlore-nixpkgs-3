From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 17:12:19 +0000
Message-ID: <85367.rc409717641@nixpkgs.nixlore.dev>
In-Reply-To: <85367.rc409498198@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev> <85367.rc409498198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#discussion_r409717641
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -1,67 +1,68 @@
> -{ stdenv, fetchFromGitHub, makeWrapper
> -, asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2, libxslt
> -, coreutils, gawk, gnugrep, gnused, jq, nix }:
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, asciidoc, docbook_xml_dtd_45, git
> +, docbook_xsl, libxml2, libxslt, coreutils, gawk, gnugrep, gnused, jq, nix
> +, installShellFiles }:

I have `nixpkgs-fmt` in a save-hook so all formatting is due to that.
