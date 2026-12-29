From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Tue, 29 Dec 2026 18:21:52 +0000
Message-ID: <608802.rc5089479231@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#discussion_r5089479231
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229182152._1aeZDxiMWR8GQOVxPT5M61iW5YTef2lTF1tvZ2wCDs@z>

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "Tcl scripting language";
> -    homepage = "https://www.tcl-lang.org/";
> +    homepage = "https://github.com/tcltk/tcl";

What? _Why_?? Github isn't even the main repo. Can we _please_ check LLM-generated code before opening PRs?
