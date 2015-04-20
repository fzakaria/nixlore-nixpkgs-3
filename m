From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluating networkd fails
Date: Mon, 20 Apr 2015 09:01:46 +0000
Message-ID: <7476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7476
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since f8dbe5f376978947067283c6d03087d7948c50de it seems that `networkd` will not evaluate. I get the following error:

```
hydra-eval-jobs returned exit code 1:
error: undefined variable ‘makeUnit’ at /nix/store/mxy6pcscj972yfm1ndi6k43i2qriy8j1-git-export/nixos/modules/system/boot/networkd.nix:618:31
(use ‘--show-trace’ to show detailed location information)
```

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7476
