From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package helm-0.7.1 fails to build in NixOS
Date: Sun, 29 Nov 2015 13:24:04 +0000
Message-ID: <11345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11345
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nixos version is 15.09.706.45128de (Dingo). Executing `nix-env -iA nixos.haskellPackages.helm
` gives the following:

```
Preprocessing library helm-0.7.1...

src/FRP/Helm.hs:44:18:
    Could not find module ‘Graphics.UI.SDL’
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/5wdg2pn5cf27n8qh6xifpspcn3xb42va-helm-0.7.1.drv’ failed with exit code 1
error: build of ‘/nix/store/5wdg2pn5cf27n8qh6xifpspcn3xb42va-helm-0.7.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11345
