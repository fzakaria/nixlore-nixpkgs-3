From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Sun, 20 Jan 2019 14:35:09 +0000
Message-ID: <54263.rc249281630@nixpkgs.nixlore.dev>
In-Reply-To: <54263.patch.2a98facd91f8@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev> <54263.patch.2a98facd91f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#discussion_r249281630
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/overcommit/default.nix b/pkgs/applications/version-management/git-and-tools/overcommit/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv {

This should probably be `bundlerApp`.
