From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkchromecast: init at 5872a246
Date: Thu, 11 Apr 2019 05:32:32 +0000
Message-ID: <59280.rc274262872@nixpkgs.nixlore.dev>
In-Reply-To: <59280.patch.49077f1a7588@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev> <59280.patch.49077f1a7588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280#discussion_r274262872
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, buildPythonApplication, pulseaudio

use `python3Packages` as argument instead
