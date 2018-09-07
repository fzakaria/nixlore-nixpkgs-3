From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.9.0 -> 0.10.0
Date: Fri, 07 Sep 2018 18:51:27 +0000
Message-ID: <46331.rc216055642@nixpkgs.nixlore.dev>
In-Reply-To: <46331.patch.927af60969eb@nixpkgs.nixlore.dev>
References: <46331@nixpkgs.nixlore.dev> <46331.patch.927af60969eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46331#discussion_r216055642
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -1,19 +1,24 @@
> -{ stdenv, fetchFromGitHub, rustPlatform, asciidoc, docbook_xsl, libxslt  }:
> +{ stdenv, fetchFromGitHub, rustPlatform, asciidoc, docbook_xsl, libxslt
> +, withPCRE2 ? false, pcre2 ? null

or `withPcre2` 
or `withpcre2`?
