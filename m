From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitles-rs: init at 20180611
Date: Fri, 12 Oct 2018 06:43:14 +0000
Message-ID: <48139.rc224684405@nixpkgs.nixlore.dev>
In-Reply-To: <48139.patch.a9ba58f975e1@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev> <48139.patch.a9ba58f975e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139#discussion_r224684405
X-GitHub-Login: nlewo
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

There are releases in the Github repo. Would it be possible to use the latest one?
