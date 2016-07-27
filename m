From: "eikek" <eikek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass show -c doesn't copy to clipboard
Date: Wed, 27 Jul 2016 10:51:36 +0000
Message-ID: <17296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17296
X-GitHub-Login: eikek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recently updated to nixos-unstable, now its 16.09pre87381.ddb7588 (Flounder). If I use pass (the password manager) like this

```
pass show -c some/entry
```

the clipboard doesn't contain the password. If I use nixos-unstable at commit 125ffff0, it works.
### Steps to reproduce
- install X and pass
- log into x
- run pass show -c some/entry (create it, if necessary: pass generate some/entry 10)
## Technical details
- System: NixOS: `16.09pre87381.ddb7588 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre87431.3badad8`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17296
