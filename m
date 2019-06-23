From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new: python-modules/tinytag at 1.2.2
Date: Sun, 23 Jun 2019 16:11:26 +0000
Message-ID: <63661.rc296488057@nixpkgs.nixlore.dev>
In-Reply-To: <63661.patch.cc8151dbc55a@nixpkgs.nixlore.dev>
References: <63661@nixpkgs.nixlore.dev> <63661.patch.cc8151dbc55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63661#discussion_r296488057
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchPypi, substituteAll, python3Packages }:

explicit arguments instead of `python3Packages`
