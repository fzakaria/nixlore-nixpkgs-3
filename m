From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 6.2.4 -> 6.3.2
Date: Thu, 06 Sep 2018 06:23:45 +0000
Message-ID: <44038.rc215507648@nixpkgs.nixlore.dev>
In-Reply-To: <44038.rc215441253@nixpkgs.nixlore.dev>
References: <44038@nixpkgs.nixlore.dev> <44038.rc215441253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44038#discussion_r215507648
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kibana/6.x.nix b/pkgs/development/tools/misc/kibana/6.x.nix
> @@ -1,17 +1,45 @@
> -{ stdenv, makeWrapper, fetchurl, elk6Version, nodejs, coreutils, which }:
> +{ elk6Version
> +, enableUnfree ? true

Ah I missed that part, and the changelog entry explains what's going on. I was only lookig at hydra jobs.
