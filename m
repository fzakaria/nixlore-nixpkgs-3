From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sat, 25 Jul 2020 23:44:47 +0000
Message-ID: <75584.rc460457983@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc388955005@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc388955005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r460457983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -0,0 +1,6 @@
> +{ lib, pkgs }: {

@Profpatsch Just added a docstring explaining pkgs-lib: https://github.com/NixOS/nixpkgs/pull/75584/files#diff-fa126a2182114f76a8e8df7ed256395d. Does that look good?
