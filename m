From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: add rouge to dependencies
Date: Sun, 23 Jun 2019 19:24:31 +0000
Message-ID: <63689.rc296494931@nixpkgs.nixlore.dev>
In-Reply-To: <63689@nixpkgs.nixlore.dev>
References: <63689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63689#discussion_r296494931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/rebuild-gemset.nix b/pkgs/tools/typesetting/asciidoctor/rebuild-gemset.nix
> @@ -0,0 +1,18 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +  pkgs.mkShell {
> +# TODO: how to reuse the list from default.nix?
> +    buildInputs = with pkgs; [

I'd think with #62971 this would be unnecessary.
