From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compcert: fix source hash
Date: Mon, 18 Mar 2019 11:11:48 +0000
Message-ID: <57848.rc266391537@nixpkgs.nixlore.dev>
In-Reply-To: <57848.patch.338f5208b397@nixpkgs.nixlore.dev>
References: <57848@nixpkgs.nixlore.dev> <57848.patch.338f5208b397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57848#discussion_r266391537
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/compcert/default.nix b/pkgs/development/compilers/compcert/default.nix
> @@ -16,15 +16,14 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url    = "http://compcert.inria.fr/release/${name}.tgz";

 This should be more stable https://github.com/AbsInt/CompCert

Hopefully the archives don't defer too much.
