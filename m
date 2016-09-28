From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3netsrv: init at 1.1.0
Date: Wed, 28 Sep 2016 20:22:25 +0000
Message-ID: <19035.rc81008337@nixpkgs.nixlore.dev>
In-Reply-To: <19035.rc80952616@nixpkgs.nixlore.dev>
References: <19035@nixpkgs.nixlore.dev> <19035.rc80952616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19035#discussion_r81008337
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ps3netsrv/default.nix b/pkgs/servers/ps3netsrv/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit, clang, makeWrapper, gnugrep }:

you are right, they are relicts from building the nix expression. fixed
