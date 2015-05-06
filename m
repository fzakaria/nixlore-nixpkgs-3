From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Wed, 06 May 2015 06:08:04 +0000
Message-ID: <7659.c99336406@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-99336406
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @cstrahan I don't see any `haskellngPackages.self` in nix-repl, so I assume the `packageOverrides` idiom can be made to work without making self/pkgs an attribute in the attribute set being overridden? Obviously we want overriding to work, but if it can be done without exposing `pkgs` all the better, as at it confusing and redundant (IMO) to expose self/pkgs as an attribute in the resulting fix-point attribute set.
