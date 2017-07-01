From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Sat, 01 Jul 2017 14:02:29 +0000
Message-ID: <26510.rc125162746@nixpkgs.nixlore.dev>
In-Reply-To: <26510.rc125124690@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev> <26510.rc125124690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#discussion_r125162746
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/toggl/default.nix b/pkgs/misc/toggl/default.nix
> @@ -0,0 +1,27 @@
> +{ qtbase, poco, fetchFromGitHub, stdenv, makeQtWrapper, perl, readline,
> +  qtx11extras, qtwebkit, qmakeHook ,uncrustify, libXScrnSaver, scrnsaverproto }:
> +stdenv.mkDerivation {
> +  name = "toggl";

Thanks, I'll fix this.
but it's still non working package...
