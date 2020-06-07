From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 07 Jun 2020 10:22:18 +0000
Message-ID: <87258.rc436347776@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc432909731@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc432909731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r436347776
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> +{ stdenv, fetchFromGitHub, python, zip, makeWrapper, fetchurl, pkgconfig, git
> +, rsync, makeDesktopItem, runtimeShell, writeScript, runCommand
> +, nodejs, yarn, libsecret, xorg, ripgrep, electron }:
> +
> +with stdenv.lib;

Should be fixed now
