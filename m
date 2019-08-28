From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakounePlugins: Add 5 kakoune plugins
Date: Wed, 28 Aug 2019 01:46:19 +0000
Message-ID: <67593.rc318362207@nixpkgs.nixlore.dev>
In-Reply-To: <67593.patch.409d5090d1c4@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev> <67593.patch.409d5090d1c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593#discussion_r318362207
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/default.nix b/pkgs/applications/editors/kakoune/plugins/default.nix
> @@ -0,0 +1,10 @@
> +{ pkgs, parinfer-rust }:
> +
> +{
> +  inherit parinfer-rust;
> +  kak-fzf = pkgs.callPackage ./kak-fzf.nix { };

Alphabetize!  This is where the merge conflicts will happen, and that will make it easier to sort out.
