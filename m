From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [HaskellNG] gtk-tray-manager misses gtk >=0.12.1 && <0.14
Date: Thu, 22 Jan 2015 16:47:48 +0000
Message-ID: <5902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5902
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was trying to install `taffybar` and got
```
Configuring gtk-traymanager-0.1.5...
Setup: At least the following dependencies are missing:
gtk >=0.12.1 && <0.14
builder for ‘/nix/store/fk6hvg0ls8vgkv03jd2asp73vvamzhf9-haskell-gtk-traymanager-0.1.5.drv’ failed with exit code 1
```
cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5902
