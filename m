From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-android
Date: Sun, 27 Sep 2015 21:53:34 +0000
Message-ID: <9973.c143597361@nixpkgs.nixlore.dev>
In-Reply-To: <9973@nixpkgs.nixlore.dev>
References: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973#issuecomment-143597361
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've succeeded in incorporating ghc-android with current haskell-module system in nixpkgs. So one can use ghc-android like this:  
https://github.com/wavewave/nix-build-ghc-android/blob/3d8169d79cab8a28d4325677ecb8929c5a06ff73/shell.nix#L9

Changes that I did in nixpkgs is presented in this directory: https://github.com/wavewave/nix-build-ghc-android/tree/3d8169d79cab8a28d4325677ecb8929c5a06ff73/nixpkgs

It's fairly similar to how to handle ghcjs. Now we can start patch cabal packages regarding arm android specific issues using configuration-ghc-android.nix.
