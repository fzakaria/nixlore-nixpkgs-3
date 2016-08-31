From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.xkbOptions doesn't take effect
Date: Wed, 31 Aug 2016 23:19:48 +0000
Message-ID: <18173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18173
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.xserver.xkbOptions` don't take effect in KDE5, Xmonad, and Gnome3. Requires running
```
$ setxkbmap
```
manually after login would however fix the issue.
### Steps to reproduce

None
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre90254.6b20d5b (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.3
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09pre90254.6b20d5b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18173
