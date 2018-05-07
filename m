From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 18:59:32 +0000
Message-ID: <40139.rc186516219@nixpkgs.nixlore.dev>
In-Reply-To: <40139.patch.8b0fce8cb101@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.patch.8b0fce8cb101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186516219
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -300,7 +305,7 @@ stdenv.mkDerivation {
>  
>    inherit dynamicLinker expand-response-params;
>  
> -  # for substitution in utils.sh
> +  # for substitution in utils.bash

What is making these bash scripts? I know we have in the past assumed bash - but it seemed nice to make these in theory work on non-Bash shells.
