From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Sat, 09 Feb 2019 03:38:55 +0000
Message-ID: <55413.rc255286020@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc255273048@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc255273048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r255286020
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwaren_rs/default.nix b/nixos/modules/services/security/bitwaren_rs/default.nix
> @@ -0,0 +1,477 @@
> +{ config, lib, pkgs, ... }:
> +
> +with import <nixpkgs/lib>;

Whoops, I seem to not to have undone that test case. It was to make sure that it would work with the standard lib rather than my modified lib.
