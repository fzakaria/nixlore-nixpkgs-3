From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: right click "format disk..." stopped working in Gnome Files
Date: Wed, 29 Apr 2020 11:45:26 +0000
Message-ID: <86315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86315
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can not format disk in Gnome anymore since updating to 20.03

**To Reproduce**
Steps to reproduce the behavior:
1. Insert a disk
2. Right click "format" in Gnome Files
3. Nothing happens

**Expected behavior**
The format disk dialog pops up

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/628387/80592247-6cab3400-8a1f-11ea-8343-caffeea6ee9e.png)

**Additional context**
Gnome files logs the following to `journalctl -xef`
```
Apr 29 13:41:57 t490s org.gnome.Nautilus[1875]: Cannot parse integer value “1e00007” for --xid
```
Ubuntu also seems affected: https://bugs.launchpad.net/ubuntu/+source/nautilus/+bug/1853784

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86315
