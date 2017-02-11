From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] range-v3: init at 2017-01-30
Date: Sat, 11 Feb 2017 14:29:29 +0000
Message-ID: <22661.rc100668434@nixpkgs.nixlore.dev>
In-Reply-To: <22661.patch.630af3a15448@nixpkgs.nixlore.dev>
References: <22661@nixpkgs.nixlore.dev> <22661.patch.630af3a15448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22661#discussion_r100668434
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/range-v3/default.nix b/pkgs/development/libraries/range-v3/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, cmake }:

`cmake` looks unused
