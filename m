From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace make/build/configure/patchFlags with nix lists
Date: Sun, 27 Oct 2019 15:37:36 +0000
Message-ID: <72085.rc339349159@nixpkgs.nixlore.dev>
In-Reply-To: <72085.rc339342730@nixpkgs.nixlore.dev>
References: <72085@nixpkgs.nixlore.dev> <72085.rc339342730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72085#discussion_r339349159
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -94,7 +94,7 @@ deis = buildGoPackage rec {
> 
>    goDeps = ./deps.nix; <co xml:id='ex-buildGoPackage-3' />
> 
> -  buildFlags = "--tags release"; <co xml:id='ex-buildGoPackage-4' />
> +  buildFlags = [ "--tags" "release" ]; <co xml:id='ex-buildGoPackage-4' />

oh, sorry, it is fine, I misread it.
