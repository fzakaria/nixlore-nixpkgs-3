From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Tue, 12 Mar 2024 10:05:32 +0000
Message-ID: <83098.c1991247679@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-1991247679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.cabal2nix` isn't used by `callCabal2nix`.
