From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urdfdom, console-bridge: init
Date: Thu, 21 May 2020 09:20:46 +0000
Message-ID: <85983.rc428541830@nixpkgs.nixlore.dev>
In-Reply-To: <85983.patch.061f2b351114@nixpkgs.nixlore.dev>
References: <85983@nixpkgs.nixlore.dev> <85983.patch.061f2b351114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85983#discussion_r428541830
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/console-bridge/default.nix b/pkgs/development/libraries/console-bridge/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:

For consistency:

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake }:

```
