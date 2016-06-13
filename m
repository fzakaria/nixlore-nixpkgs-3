From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electrong: 0.36.2 to 1.2.2 bump
Date: Mon, 13 Jun 2016 23:32:09 +0000
Message-ID: <16223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16223
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

electron-quick-start guide won't work with **0.36.2** so i had to bump it to **1.2.2!**

```
electron main.js
```

works now out of the box
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16223
base-commit: 7ae1e9bb6ddf914b660e8c18102d3373d5fdc975
