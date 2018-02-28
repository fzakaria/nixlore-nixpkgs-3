From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsdcc: init at unstable-2018-02-24
Date: Wed, 28 Feb 2018 23:14:44 +0000
Message-ID: <35463.rc171417350@nixpkgs.nixlore.dev>
In-Reply-To: <35463.patch.73004032b57b@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev> <35463.patch.73004032b57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463#discussion_r171417350
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, sdcc, fetchFromGitHub, ... }:

Please remove ```...``` and list each needed input explicitly.
