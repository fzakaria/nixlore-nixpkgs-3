From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 09 Jul 2018 15:13:08 +0000
Message-ID: <33589.rc201039533@nixpkgs.nixlore.dev>
In-Reply-To: <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev> <33589.patch.218d4dc154fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#discussion_r201039533
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -77,8 +77,13 @@ rec {
>  
>      , ... } @ attrs:
>  
> -    # TODO(@Ericson2314): Make this more modular, and not O(n^2).

I believe this about the hardening flags, but it's quite unclear so I just removed it.
