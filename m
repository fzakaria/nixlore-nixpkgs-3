From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add site.tmac to fix man page coloring
Date: Wed, 05 Jul 2017 00:31:44 +0000
Message-ID: <27061.rc125538693@nixpkgs.nixlore.dev>
In-Reply-To: <27061.rc125191525@nixpkgs.nixlore.dev>
References: <27061@nixpkgs.nixlore.dev> <27061.rc125191525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27061#discussion_r125538693
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -59,6 +59,9 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      rm $doc/share/doc/groff/examples/hdtbl/*color*ps

This is unrelated to the change, so I'm going to leave it untouched in this PR.
