From: "bhougland18" <bhougland18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowchef: init at 0.5.0
Date: Sun, 05 Apr 2020 02:45:30 +0000
Message-ID: <84305.rc403640504@nixpkgs.nixlore.dev>
In-Reply-To: <84305.rc403634673@nixpkgs.nixlore.dev>
References: <84305@nixpkgs.nixlore.dev> <84305.rc403634673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84305#discussion_r403640504
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowchef/default.nix b/pkgs/applications/window-managers/windowchef/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, libxcb, libXrandr
> +, xcbutil, xcbutilkeysyms, xcbutilwm, xcbproto
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "windowchef";
> +  version = "v0.5.0";

This is actually a unique circumstance because while I was creating this package I was added as a maintainer on commit #84284.  However, when I looked it was bhougland instead of bhougland18, so i acually removed myself from the maintainers on the third commit.  It was a crazy timing issue.
