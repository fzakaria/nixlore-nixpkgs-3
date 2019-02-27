From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Wed, 27 Feb 2019 15:01:47 +0000
Message-ID: <55367.rc260788730@nixpkgs.nixlore.dev>
In-Reply-To: <55367.rc257533416@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.rc257533416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r260788730
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> +{
> +  stdenv, lib, fetchFromGitHub, buildPackages,
> +  enableStatic ? false,
> +  enableMininal ? false,

Take a look at this again, it's `MiniMal`, not `MiniNal`. This flag should be called `enableMinimal`.
