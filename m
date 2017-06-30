From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Fri, 30 Jun 2017 20:31:20 +0000
Message-ID: <26510.rc125124690@nixpkgs.nixlore.dev>
In-Reply-To: <26510.patch.35fa2606427e@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev> <26510.patch.35fa2606427e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#discussion_r125124690
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/toggl/default.nix b/pkgs/misc/toggl/default.nix
> @@ -0,0 +1,27 @@
> +{ qtbase, poco, fetchFromGitHub, stdenv, makeQtWrapper, perl, readline,
> +  qtx11extras, qtwebkit, qmakeHook ,uncrustify, libXScrnSaver, scrnsaverproto }:
> +stdenv.mkDerivation {
> +  name = "toggl";

The name should contain a version string.
