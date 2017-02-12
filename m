From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 22:38:48 +0000
Message-ID: <22716.rc100706819@nixpkgs.nixlore.dev>
In-Reply-To: <22716.patch.836ab672a89c@nixpkgs.nixlore.dev>
References: <22716@nixpkgs.nixlore.dev> <22716.patch.836ab672a89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22716#discussion_r100706819
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -0,0 +1,20 @@
> +{pkgs, stdenv, xorg, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "worker";
> +  version = "3.8.5";
> +
> +src = fetchurl {

Can you indent this one level, same with the meta section.
