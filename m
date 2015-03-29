From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Leksah
Date: Sun, 29 Mar 2015 04:00:02 +0000
Message-ID: <7063.c87349620@nixpkgs.nixlore.dev>
In-Reply-To: <7063@nixpkgs.nixlore.dev>
References: <7063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7063#issuecomment-87349620
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of fixes needed in `cabal2nix`, it appears `cabal2nix` doesn't remove the bounds for dependencies listed under a conditional branch (`haskell-src-meta` is an example). @abbradar, do you know if there's an open issue on `cabal2nix`'s repo? Or should I open one?

**Edit:** Oops, that's `jailbreak-cabal` that I was referring to, not `cabal2nix`. I'll report an issue there.
