From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add rouge to dependencies
Date: Tue, 25 Jun 2019 20:05:53 +0000
Message-ID: <63689.rc297370044@nixpkgs.nixlore.dev>
In-Reply-To: <63689.rc296494931@nixpkgs.nixlore.dev>
References: <63689@nixpkgs.nixlore.dev> <63689.rc296494931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63689#discussion_r297370044
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/rebuild-gemset.nix b/pkgs/tools/typesetting/asciidoctor/rebuild-gemset.nix
> @@ -0,0 +1,18 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +  pkgs.mkShell {
> +# TODO: how to reuse the list from default.nix?
> +    buildInputs = with pkgs; [

sorry, not quite sure what you mean :) do you mean this file, or this list here? (I'm still rather new to nix language, and inter-module dependency handling)

any chance you could update the PR to the preferred approach? (I think I checked that GH checkbox allowing maintainer updates)

please also see my other comment on the PR where I failed to generate the gemset and Gemfile.lock in any other approach I've tried...
