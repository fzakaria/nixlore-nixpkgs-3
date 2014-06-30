From: "pradermecker" <pradermecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod 4.0.2 or 4.1.3 not working within emacs (errors with vim)
Date: Mon, 30 Jun 2014 16:51:02 +0000
Message-ID: <3146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3146
X-GitHub-Login: pradermecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I update ghc-mod from nixos 14.04 (v. 4.0.2) or from channel `nixpkgs-unstable` (4.1.3), emacs will hang forever whenever I open an haskell file.

So it actually works if I remove the updates and use ghc-mod 3.1.4.

I am using the emacs ghc mode from "http://melpa-stable.milkbox.net/packages/".

Note that I am using `emacs` in Arch linux with the exact same version of the ghc mode (just updated from `melpa-stable`) , the exact same `init.el`, `ghc-mod 4.1.2` and the exact same version of emacs (24.3.1) and  everything works fine there.

I also get this error with vim with all versions (`3.1.4`, `4.0.2` or `4.1.3`) :

```
Error detected while processing function ghcmod#util#check_version:
line    3:
E684: list index out of range: 0
E15: Invalid expression: a:version[l:i] > l:ghc_mod_version[l:i]
```

PS: I am under the impression that this setting was working fine before I update the system (both user and system). So it might be related to #3017

Thanks for your help

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3146
