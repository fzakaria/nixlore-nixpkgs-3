From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Wed, 13 May 2020 12:00:17 +0000
Message-ID: <87653.rc424381259@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc423927738@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc423927738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424381259
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, fetchFromGitHub, rustPlatform, python27 }:
> +
> +let
> +  arch = if stdenv.isDarwin then "x86_64-apple-darwin" else "x86_64-unknown-linux-gnu";

The changes have been pushed but I've not tested them on Mac or an aarch64 arm machine yet. I'll resolve these conversations & track the testing progress above in the "Built on platform(s)" section
