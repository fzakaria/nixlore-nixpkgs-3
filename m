From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak app can't use org.freedesktop.secrets (or at least KDE Wallet)
Date: Sun, 10 May 2020 19:30:51 +0000
Message-ID: <87533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87533
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flatpak app can't use org.freedesktop.secrets (or at least KDE Wallet).
An application like ProtonMail Bridge just doesn't work without it.
Maybe it not just a problem with Flatpak because some apps run via appimage-run also can't use secrets storage.

**To Reproduce**
Steps to reproduce the behavior:
1. Add flatpak
2. Install ProtonMail Bridge
3. Try login

**Expected behavior**
Login should end successfully.

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/977500/81508633-76794500-9305-11ea-8ff7-839f40b47c7a.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76, nixos-unstable-20.09pre221706.b61999e4ad6"`
 - channels(piotrek): `"home-manager, nixos-unstable-20.09pre223023.fce7562cf46"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87533
