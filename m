From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding ksh
Date: Sun, 06 Jan 2019 14:20:02 +0000
Message-ID: <53500.rc245510345@nixpkgs.nixlore.dev>
In-Reply-To: <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
References: <53500@nixpkgs.nixlore.dev> <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53500#discussion_r245510345
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/ksh/default.nix b/pkgs/shells/ksh/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, meson, ninja, fetchFromGitHub, gcc-unwrapped, which, python }:
> +
> +with import <nixpkgs> {};

Please remove this
