From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Mon, 26 Feb 2018 23:59:49 +0000
Message-ID: <35557.rc170776514@nixpkgs.nixlore.dev>
In-Reply-To: <35557.rc170774747@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.rc170774747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r170776514
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> -{ lib
> -, fetchFromGitHub
> -, python
> -, transmission
> -, deluge
> -, config
> +{ lib, config, python

Yeah, removed.
