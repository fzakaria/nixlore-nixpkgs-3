From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sun, 31 May 2020 13:34:26 +0000
Message-ID: <88928.rc432947751@nixpkgs.nixlore.dev>
In-Reply-To: <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev> <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#discussion_r432947751
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl }:

I can't do this since I can't use `fetchzip`
