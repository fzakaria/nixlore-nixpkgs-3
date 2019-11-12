From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deb: init at 1.21.1
Date: Tue, 12 Nov 2019 08:40:10 +0000
Message-ID: <73230.rc345073327@nixpkgs.nixlore.dev>
In-Reply-To: <73230.rc344841917@nixpkgs.nixlore.dev>
References: <73230@nixpkgs.nixlore.dev> <73230.rc344841917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73230#discussion_r345073327
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-deb/default.nix b/pkgs/tools/package-management/cargo-deb/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, runCommand, fetchFromGitHub, rustPlatform, Security }:

That slipped from me. Thanks!
