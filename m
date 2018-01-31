From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sacad: init at 2.0.6
Date: Wed, 31 Jan 2018 16:25:15 +0000
Message-ID: <34458.rc165106974@nixpkgs.nixlore.dev>
In-Reply-To: <34458.rc165106870@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev> <34458.rc165106870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458#discussion_r165106974
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
> @@ -0,0 +1,37 @@
> +{ pkgs, jpegoptim, optipng }:

In case of Python and its packages, you can pass in `python3`.
