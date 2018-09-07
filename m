From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.9.0 -> 0.10.0
Date: Fri, 07 Sep 2018 23:11:14 +0000
Message-ID: <46331.rc216107586@nixpkgs.nixlore.dev>
In-Reply-To: <46331.rc216055642@nixpkgs.nixlore.dev>
References: <46331@nixpkgs.nixlore.dev> <46331.rc216055642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46331#discussion_r216107586
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -1,19 +1,24 @@
> -{ stdenv, fetchFromGitHub, rustPlatform, asciidoc, docbook_xsl, libxslt  }:
> +{ stdenv, fetchFromGitHub, rustPlatform, asciidoc, docbook_xsl, libxslt
> +, withPCRE2 ? false, pcre2 ? null

I think it's fine as is. Camel casing looks weird for abbreviations anyway.
