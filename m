From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Sun, 04 Oct 2015 17:39:32 +0000
Message-ID: <10215.c145368454@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145368454
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, @bennofs's expression was
``` nix
haskell.packages.ghcjs.override {
  packageSetConfig = callPackage
    <nixpkgs/development/haskell-modules/configuration-lts-3.6.nix>
    {};
}
```
