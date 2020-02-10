From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Mon, 10 Feb 2020 17:27:05 +0000
Message-ID: <79699.rc377206861@nixpkgs.nixlore.dev>
In-Reply-To: <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.patch.2ac8f8faebc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r377206861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, pkgs }:

We usually import all the necessary arguments not with `pkgs` but with each package showing up in the list here.
