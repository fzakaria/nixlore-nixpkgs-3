From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Sat, 12 Jan 2019 20:02:01 +0000
Message-ID: <53782.rc247324317@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bc820fa1e4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247324317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, python3, substituteAll, locale }:
> +
> +let
> +  click6 = python3.pkgs.click.overridePythonAttrs (oldAttrs: rec {

If older version of click is necessary, could you open an upstream bug asking for them to update to click 7 and add link here?
