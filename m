From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Wed, 30 Jan 2019 13:31:31 +0000
Message-ID: <54893.rc252255966@nixpkgs.nixlore.dev>
In-Reply-To: <54893.rc252035638@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.rc252035638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252255966
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix-telegram/default.nix b/pkgs/development/python-modules/mautrix-telegram/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, python3 }:
> +
> +let
> +
> +  localPython = python3.override {

I applied patches so I don't need packageOverrides anymore, and the manual is suggesting that this is the preferred method when a python library is also a application.
