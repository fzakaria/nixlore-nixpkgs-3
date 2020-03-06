From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 06 Mar 2020 15:05:32 +0000
Message-ID: <75584.rc388955005@nixpkgs.nixlore.dev>
In-Reply-To: <75584.patch.b6c540a87cf4@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.patch.b6c540a87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r388955005
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -0,0 +1,6 @@
> +{ lib, pkgs }: {

There should be a docstring or README.md describing the idea behind pkgs-lib.
