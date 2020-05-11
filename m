From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyp: init at 1.0.0
Date: Mon, 11 May 2020 17:07:01 +0000
Message-ID: <87605.rc423188584@nixpkgs.nixlore.dev>
In-Reply-To: <87605.patch.9d481377c1cd@nixpkgs.nixlore.dev>
References: <87605@nixpkgs.nixlore.dev> <87605.patch.9d481377c1cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87605#discussion_r423188584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyp/default.nix b/pkgs/development/tools/pyp/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, python3Packages, pkgs }:

No pkgs but explicit parameters such as jq and bc.
