From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.8.5.0
Date: Sat, 13 Jul 2019 18:26:12 +0000
Message-ID: <64704.rc303214359@nixpkgs.nixlore.dev>
In-Reply-To: <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev> <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704#discussion_r303214359
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/spago/default.nix b/pkgs/development/web/spago/default.nix
> @@ -0,0 +1,54 @@
> +{ pkgs ? import <nixpkgs> {} }:

You should not import nixpkgs from within nixpkgs
