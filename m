From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init shiori
Date: Sun, 22 Sep 2019 16:50:09 +0000
Message-ID: <69255.rc326910003@nixpkgs.nixlore.dev>
In-Reply-To: <69255.rc326909458@nixpkgs.nixlore.dev>
References: <69255@nixpkgs.nixlore.dev> <69255.rc326909458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69255#discussion_r326910003
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/shiori/default.nix b/pkgs/servers/web-apps/shiori/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

it seems lots of other prs are using buildGoModule, so I wouldn't worry about it unless someone else suggests changing it
