From: "martinklepsch" <martinklepsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Tue, 18 Aug 2015 22:42:24 +0000
Message-ID: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started using Nix on OS X El Capitan and besides some initial hickups/misunderstandings things are working smoothly now. :+1: 

One issue I encountered is that I cannot build emacs. I'm using Emacs installed via Homebrew Cask for now. Mostly logging this so others can find it/test it.

The full output of `nix-env -i emacs-24.5-mac-5.9` is pasted here: http://sprunge.us/gLDX

I think the relevant parts are the ones showing up when searching for `error:`. I tried with both XCode-beta and plain command line tools installed. With XCode installed I got even weirder errors resulting in things like `checking whether the C compiler works... no`.

Not sure what to do from here but if anyone has some ideas but no El Capitan installation at hand I'm happy to try.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9329
