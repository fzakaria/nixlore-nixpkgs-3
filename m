From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-kde-theme: init 2017-11-09
Date: Mon, 01 Jan 2018 22:23:05 +0000
Message-ID: <33208.rc159164990@nixpkgs.nixlore.dev>
In-Reply-To: <33208.rc159141507@nixpkgs.nixlore.dev>
References: <33208@nixpkgs.nixlore.dev> <33208.rc159141507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33208#discussion_r159164990
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc-kde/default.nix b/pkgs/misc/themes/arc-kde/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Yeah, not really sure what I was thinking.

I was working on this for myself and forgot to add the `meta` stuff before I pushed.
