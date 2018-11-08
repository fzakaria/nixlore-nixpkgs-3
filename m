From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitles-rs: init at 20180611
Date: Thu, 08 Nov 2018 15:57:18 +0000
Message-ID: <48139.rc231946146@nixpkgs.nixlore.dev>
In-Reply-To: <48139.rc224684405@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev> <48139.rc224684405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139#discussion_r231946146
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subtitles-rs/default.nix b/pkgs/applications/video/subtitles-rs/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "subtitles-rs";
> +  version = "20180611";

Tried and it failed. See my last message
