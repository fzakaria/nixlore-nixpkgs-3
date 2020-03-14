From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 17:00:06 +0000
Message-ID: <82453.rc392602844@nixpkgs.nixlore.dev>
In-Reply-To: <82453.rc392601568@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev> <82453.rc392601568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#discussion_r392602844
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/testproject/default.nix b/testproject/default.nix
> @@ -0,0 +1,25 @@
> +{ pkgs ? import <nixpkgs> {} }:

Doh! I thought I did but probably got confused by a rebase.
