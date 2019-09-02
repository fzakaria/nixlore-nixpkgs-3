From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biber: fix currently broken tests
Date: Mon, 02 Sep 2019 22:51:49 +0000
Message-ID: <67926.rc320052999@nixpkgs.nixlore.dev>
In-Reply-To: <67926.patch.5c0478a9ab1f@nixpkgs.nixlore.dev>
References: <67926@nixpkgs.nixlore.dev> <67926.patch.5c0478a9ab1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67926#discussion_r320052999
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
> @@ -10,6 +10,20 @@ perlPackages.buildPerlModule {
>  
>    src = "${biberSource}/source/bibtex/biber/biblatex-biber.tar.gz";
>  
> +  patches = [

@volth good idea - I updated the PR. feel free to merge if you agree.
