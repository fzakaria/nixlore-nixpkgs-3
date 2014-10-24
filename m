From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package sbv not recognized by ghc and ghci
Date: Fri, 24 Oct 2014 11:49:35 +0000
Message-ID: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is my [`~/.nixpkgs/config.nix`](http://lpaste.net/113142).
All the packages listed there work, in the sense that they are recognised by emacs+haskellMode, ghci and ghc during normal operations.

The package sbv, however, does not: it isn't recognized by emacs, and when I try to import it in ghci or compile a file importing it, I get an error along the lines of: 

```
Could not find module ‘Data.SBV’
Perhaps you meant Data.Set (from containers-0.5.5.1)
Use -v to see a list of the files searched for.
```

Do you have the same problem?

Edit: I'm on nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4652
