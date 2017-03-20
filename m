From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Mon, 20 Mar 2017 09:35:32 +0000
Message-ID: <23812.rc106859330@nixpkgs.nixlore.dev>
In-Reply-To: <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r106859330
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchurl, bash, cmake,
> +  qt, graphviz,
> +  qmakeHook, makeQtWrapper,
> +  perl, python, php

According to the [style guide](https://nixos.org/nixpkgs/manual/#sec-syntax) (“Function formal arguments”), lines with arguments do not end with commas.

`bash` and `graphviz` are unused.
