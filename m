From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 25 Jun 2018 07:14:26 +0000
Message-ID: <42543.rc197697566@nixpkgs.nixlore.dev>
In-Reply-To: <42543.patch.8bedfb8c9737@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev> <42543.patch.8bedfb8c9737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#discussion_r197697566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchFromGitHub, python }:

Please have a look at the other expressions in this folder. The exact dependencies need to be passed.
