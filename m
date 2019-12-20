From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Fri, 20 Dec 2019 13:50:11 +0000
Message-ID: <76082.rc360379498@nixpkgs.nixlore.dev>
In-Reply-To: <76082@nixpkgs.nixlore.dev>
References: <76082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082#discussion_r360379498
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
> @@ -0,0 +1,26 @@
> +{ stdenv
> +, fetchFromGitHub
> +, python3Packages
> +, makeWrapper
> +, patch
> +}:
> +{ rev, sha256 }:
> +stdenv.mkDerivation {

This expression lacks good whitespace like other expressions in nixpkgs.

See like https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/pantheon/apps/elementary-camera/default.nix
