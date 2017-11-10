From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-secret: init at 0.2.2
Date: Fri, 10 Nov 2017 18:14:13 +0000
Message-ID: <31486.rc150303137@nixpkgs.nixlore.dev>
In-Reply-To: <31486.rc150284014@nixpkgs.nixlore.dev>
References: <31486@nixpkgs.nixlore.dev> <31486.rc150284014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31486#discussion_r150303137
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-secret/default.nix b/pkgs/applications/version-management/git-and-tools/git-secret/default.nix
> @@ -0,0 +1,36 @@
> +{ pkgs, stdenv, lib, fetchFromGitHub, makeWrapper, git, gnupg }:

Good catch, removed.
