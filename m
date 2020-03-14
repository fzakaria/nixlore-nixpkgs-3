From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 16:40:37 +0000
Message-ID: <82453.rc392601568@nixpkgs.nixlore.dev>
In-Reply-To: <82453.r374738034@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev> <82453.r374738034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#discussion_r392601568
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/testproject/default.nix b/testproject/default.nix
> @@ -0,0 +1,25 @@
> +{ pkgs ? import <nixpkgs> {} }:

these testproject files need to be removed.
