From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Thu, 02 May 2019 20:11:10 +0000
Message-ID: <60747.rc280577671@nixpkgs.nixlore.dev>
In-Reply-To: <60747@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r280577671
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, pkgconfig, fetchFromGitHub, qt5, boost, openssl }:

please use qtbase etc. as arguments instead of qt5: see https://nixos.org/nixpkgs/manual/#ssec-qt-applications for details.
