From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: add darwin-specific package
Date: Mon, 27 Feb 2017 20:36:26 +0000
Message-ID: <23204.rc103305643@nixpkgs.nixlore.dev>
In-Reply-To: <23204@nixpkgs.nixlore.dev>
References: <23204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23204#discussion_r103305643
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore-darwin/default.nix b/pkgs/applications/audio/musescore-darwin/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, undmg }:

I think it's better to put this in `applications/audio/musescore/darwin.nix`
