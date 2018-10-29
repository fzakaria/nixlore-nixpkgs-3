From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 29 Oct 2018 12:18:05 +0000
Message-ID: <49376.rc228901644@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc228895104@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc228895104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r228901644
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> +{ oraclejdk, stdenv, fetchurl, makeWrapper }:

Thank you for your suggestion. Formerly, `oraclejdk` was indeed required here; after your comment I tried out `jre` once more—and it does seem to work now as well.
