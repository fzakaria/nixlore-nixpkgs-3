From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakounePlugins: Add 5 kakoune plugins
Date: Wed, 28 Aug 2019 17:32:18 +0000
Message-ID: <67593.rc318705038@nixpkgs.nixlore.dev>
In-Reply-To: <67593.rc318577710@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev> <67593.rc318577710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593#discussion_r318705038
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, fzf, skim, implBin ? "fzf" }:

I like your cleaner implementation much better. It must have been to late last night. Thank you!
