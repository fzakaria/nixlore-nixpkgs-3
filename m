From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide: abandon Google Code homepages
Date: Fri, 03 Nov 2017 19:19:43 +0000
Message-ID: <30846.rc148872844@nixpkgs.nixlore.dev>
In-Reply-To: <30846.rc148870149@nixpkgs.nixlore.dev>
References: <30846@nixpkgs.nixlore.dev> <30846.rc148870149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30846#discussion_r148872844
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/arora/default.nix b/pkgs/applications/networking/browsers/arora/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "0.11.0";
>  
>    src = fetchurl {

Thank you, done in 930414e22e1d59f1dbc0436e7ec5e8b2f0fa7e9e
