From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brainworkshop: init at 2020-03-10
Date: Tue, 17 Mar 2020 04:56:22 +0000
Message-ID: <82220.rc393445002@nixpkgs.nixlore.dev>
In-Reply-To: <82220.rc392718934@nixpkgs.nixlore.dev>
References: <82220@nixpkgs.nixlore.dev> <82220.rc392718934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82220#discussion_r393445002
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/brainworkshop/default.nix b/pkgs/games/brainworkshop/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchFromGitHub, python36 }:

This is a workaround as python3 is 3.8 something, which breaks pyglet (https://github.com/pvcraven/arcade/issues/514)
