From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Tue, 26 Jun 2018 23:14:42 +0000
Message-ID: <41420.c400492175@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#issuecomment-400492175
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@23Skidoo BTW this forces the use of `build-tool-depends` (or it's cabal2nix equivalents via hacks) for packages to get binaries. How strict ought we to be / what is the comparability story planned for Cabal 3?
