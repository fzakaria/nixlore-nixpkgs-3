From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakounePlugins: Add 5 kakoune plugins
Date: Wed, 28 Aug 2019 01:42:39 +0000
Message-ID: <67593.rc318361652@nixpkgs.nixlore.dev>
In-Reply-To: <67593.patch.df934ae94a9e@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev> <67593.patch.df934ae94a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593#discussion_r318361652
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix b/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub }:

Upon cursory inspection, this should have `git` in the input (though it could be optional), and substitute the full git path into `rc/modules/git.kak`.
