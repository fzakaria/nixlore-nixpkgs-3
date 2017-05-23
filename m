From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Tue, 23 May 2017 15:40:05 +0000
Message-ID: <25907.rc118028437@nixpkgs.nixlore.dev>
In-Reply-To: <25907.rc118015079@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.rc118015079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r118028437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, antBuild, fetchgit, git, python }:
> +
> +let
> +  version = "unstable-2016-05-07";

If you have a better idea how things should be named, please also update the coding conventions. Otherwise it gets inconsistent across reviews.
