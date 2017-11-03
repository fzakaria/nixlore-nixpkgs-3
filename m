From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide: abandon Google Code homepages
Date: Fri, 03 Nov 2017 19:05:59 +0000
Message-ID: <30846.rc148870149@nixpkgs.nixlore.dev>
In-Reply-To: <30846.patch.525380b47269@nixpkgs.nixlore.dev>
References: <30846@nixpkgs.nixlore.dev> <30846.patch.525380b47269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30846#discussion_r148870149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/arora/default.nix b/pkgs/applications/networking/browsers/arora/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "0.11.0";
>  
>    src = fetchurl {

This can be replaced by `fetchFromGitHub`.
