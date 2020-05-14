From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 06:55:37 +0000
Message-ID: <87653.rc424909702@nixpkgs.nixlore.dev>
In-Reply-To: <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.patch.409a1f074e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424909702
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,106 @@
> +{ stdenv, fetchurl, fetchFromGitHub, rust, rustPlatform, python27, installShellFiles }:

Put these on separate lines - `nixpkgs-fmt` format will show you how.
