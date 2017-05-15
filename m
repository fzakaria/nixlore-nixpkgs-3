From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at github master
Date: Mon, 15 May 2017 14:16:34 +0000
Message-ID: <25768.rc116502147@nixpkgs.nixlore.dev>
In-Reply-To: <25768.patch.5d706218dbe6@nixpkgs.nixlore.dev>
References: <25768@nixpkgs.nixlore.dev> <25768.patch.5d706218dbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25768#discussion_r116502147
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ecm-tools/default.nix b/pkgs/applications/misc/ecm-tools/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit }:
> +stdenv.mkDerivation rec {
> +  name = "ecm-tools";
> +  version = "master";

The name should consists of a name part and a version part. Please see the Nixpkgs manual on the naming guidelines.
