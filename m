From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: fix failing Hydra build
Date: Mon, 23 Jul 2018 13:54:15 +0000
Message-ID: <44011.rc204409311@nixpkgs.nixlore.dev>
In-Reply-To: <44011.rc204403532@nixpkgs.nixlore.dev>
References: <44011@nixpkgs.nixlore.dev> <44011.rc204403532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44011#discussion_r204409311
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
> @@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
>      inherit (stdenv) lib;
>      inherit
>        writeScript
> -      runCommand

Oh sure I missed that. Done.
