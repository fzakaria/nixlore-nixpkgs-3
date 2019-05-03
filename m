From: "rexim" <rexim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Fri, 03 May 2019 12:15:02 +0000
Message-ID: <60747.rc280751359@nixpkgs.nixlore.dev>
In-Reply-To: <60747.rc280577671@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.rc280577671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r280751359
X-GitHub-Login: rexim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, pkgconfig, fetchFromGitHub, qt5, boost, openssl }:

@symphorien oh, that is interesting! Thank you for the link!
