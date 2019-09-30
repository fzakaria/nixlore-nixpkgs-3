From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Mon, 30 Sep 2019 01:06:09 +0000
Message-ID: <69877.rc329382431@nixpkgs.nixlore.dev>
In-Reply-To: <69877.rc329370491@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev> <69877.rc329370491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#discussion_r329382431
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rofi-mpd/default.nix b/pkgs/applications/audio/rofi-mpd/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, python37Packages, fetchFromGitHub }:

if you really want flexibility, you would just pass pythonPackages, and in all-packages, you would pass which version you would want. `pythonPackages = python37Packages`
