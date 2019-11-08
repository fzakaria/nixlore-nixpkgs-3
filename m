From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epr: init at 2.3.0b
Date: Fri, 08 Nov 2019 15:39:22 +0000
Message-ID: <73038.rc344234190@nixpkgs.nixlore.dev>
In-Reply-To: <73038.rc344232033@nixpkgs.nixlore.dev>
References: <73038@nixpkgs.nixlore.dev> <73038.rc344232033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73038#discussion_r344234190
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/epr/default.nix b/pkgs/applications/misc/epr/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, python3Packages, fetchFromGitHub, ncurses }:

It looks like python is already finding the curses package
