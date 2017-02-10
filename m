From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: update default cases from KDM/KDE4 to SDDM/KDE5
Date: Fri, 10 Feb 2017 12:10:49 +0000
Message-ID: <22610.rc100522897@nixpkgs.nixlore.dev>
In-Reply-To: <22610.patch.b12564cc1b83@nixpkgs.nixlore.dev>
References: <22610@nixpkgs.nixlore.dev> <22610.patch.b12564cc1b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22610#discussion_r100522897
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phabricator.nix b/nixos/tests/phabricator.nix
> @@ -54,7 +54,7 @@ import ./make-test.nix ({ pkgs, ... }: {
>      client =

This test is already broken (not run by hydra, either.)
