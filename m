From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diagrams-builder pgf backend
Date: Sat, 15 Sep 2018 08:09:07 +0000
Message-ID: <46672.c421540096@nixpkgs.nixlore.dev>
In-Reply-To: <46672@nixpkgs.nixlore.dev>
References: <46672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46672#issuecomment-421540096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideAttrs` modifies `stdenv.derivation`; the Haskell package lives on a higher level, which can be changed with `overrideCabal`. See [conifguraton-nix.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-nix.nix) for some examples.
