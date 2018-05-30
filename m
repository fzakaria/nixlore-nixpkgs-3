From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Wed, 30 May 2018 14:51:38 +0000
Message-ID: <41259.rc191799387@nixpkgs.nixlore.dev>
In-Reply-To: <41259.patch.397c4b7748df@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.patch.397c4b7748df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r191799387
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -192,6 +192,13 @@ in {
>      gcc = gcc5;
>    };
>  
> +  cudatoolkit90 = common {

`cudatoolkit90` while we have `cudatoolkit9` is very confusing.

Would you mind rewriting these all to `cudatoolkit_X_X` or `cudatoolkit_X` in a separate commit, which will form the base for this change?
