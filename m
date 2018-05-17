From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/nix from buildpackages
Date: Thu, 17 May 2018 13:52:07 +0000
Message-ID: <40636.c389873694@nixpkgs.nixlore.dev>
In-Reply-To: <40636@nixpkgs.nixlore.dev>
References: <40636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40636#issuecomment-389873694
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err these are runtime dependencies of cabal2nix, right? If so, I don't think this is the right approach. My guess is that there is a `patchShebangs` messing up the prefetch script build, and I think @dtzWill recently fixed something with the Nix cross compile but maybe did so on staging.
