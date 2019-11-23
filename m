From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sat, 23 Nov 2019 18:35:51 +0000
Message-ID: <73570.rc349884085@nixpkgs.nixlore.dev>
In-Reply-To: <73570.rc349230085@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.rc349230085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349884085
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, fetchgit, ninja, nodejs, python35, ... }:

python35 is required. I also don't see any difference in your suggestion, is it possibly outdated?
