From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Mon, 30 Sep 2019 14:05:17 +0000
Message-ID: <69877.rc329595281@nixpkgs.nixlore.dev>
In-Reply-To: <69877.rc329370491@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev> <69877.rc329370491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#discussion_r329595281
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rofi-mpd/default.nix b/pkgs/applications/audio/rofi-mpd/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, python37Packages, fetchFromGitHub }:

Since this package only works with Python >= 3.6 I won't do this, but I'll note this for the future. Thanks.
