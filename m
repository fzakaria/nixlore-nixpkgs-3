From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm-packages: fix manpages on darwin
Date: Fri, 27 Jul 2018 21:10:34 +0000
Message-ID: <44164.rc205900547@nixpkgs.nixlore.dev>
In-Reply-To: <44164.patch.3ec81ae27e25@nixpkgs.nixlore.dev>
References: <44164@nixpkgs.nixlore.dev> <44164.patch.3ec81ae27e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44164#discussion_r205900547
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -386,7 +378,7 @@ in rec {
>  
>      # Hack to avoid man pages in stdenv, building bootstrap python

Make sure you update this comment.
