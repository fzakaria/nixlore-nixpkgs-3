From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Thu, 02 Aug 2018 13:41:42 +0000
Message-ID: <44322.rc207229492@nixpkgs.nixlore.dev>
In-Reply-To: <44322.patch.6857db02bddc@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev> <44322.patch.6857db02bddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#discussion_r207229492
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/config.nix b/pkgs/tools/package-management/nix/config.nix
> @@ -0,0 +1,69 @@
> +{ runtimeShell, writeReferencesToFile, runCommand
> +, nix, lib
> +}:
> +
> +{ cfg }:

If `cfg` stays, make it a lambda instead?
