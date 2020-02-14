From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Fri, 14 Feb 2020 09:38:31 +0000
Message-ID: <80037.rc379332423@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379049394@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379049394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379332423
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, composer }:

Isn't there any release tarball which contains all dependencies as well? That's at least what we're doing with e.g. nextcloud.
