From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sun, 29 Mar 2020 09:48:11 +0000
Message-ID: <82860.rc399772778@nixpkgs.nixlore.dev>
In-Reply-To: <82860.rc399722531@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.rc399722531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399772778
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, gtk3, pkg-config }:
> +
> +stdenv.mkDerivation {
> +  pname = "flips";
> +  version = "1.31";

It comes from https://github.com/Alcaro/Flips/commit/24e6c77eb8d1ed6d0eb6da400c67ea229eca2278 (the initial git revision when the code was moved to VCS), not sure why it wasn't tagged. Additionally, it is the newest version [in Arch User Repository](https://aur.archlinux.org/packages/flips/) and on https://www.smwcentral.net/?p=section&a=details&id=11474.
