From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aragorn: init at 1.2.38
Date: Thu, 11 Apr 2019 00:22:07 +0000
Message-ID: <58354.rc274220260@nixpkgs.nixlore.dev>
In-Reply-To: <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
References: <58354@nixpkgs.nixlore.dev> <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58354#discussion_r274220260
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, gcc }:

`gcc` is not required here, already included.
