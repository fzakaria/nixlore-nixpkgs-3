From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome insists to open .html files with "Signal Desktop" application eventhough it has no association
Date: Wed, 29 Apr 2020 11:32:34 +0000
Message-ID: <86314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86314
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I double click on a `.html` file it opens the Signal Desktop chat app

**To Reproduce**
Steps to reproduce the behavior:
1. install firefox
2. install signal
3. html files "open" in signal; which makes no sense as signal can't open files

**Expected behavior**
html files open in the browser

**Screenshots**

Firefox according to gnome:
![image](https://user-images.githubusercontent.com/628387/80591164-80559b00-8a1d-11ea-86ae-3d0099373cf9.png)

Signal desktop acording to gnome:
![image](https://user-images.githubusercontent.com/628387/80591207-92373e00-8a1d-11ea-8c3b-75e29925c52c.png)

![image](https://user-images.githubusercontent.com/628387/80591422-f65a0200-8a1d-11ea-820c-c0f8decd42e4.png)

**Would insert a picture of right clicking on an .html file here but PRT-SCR doesn't work when the user is right-clicking in gnome**

**Additional context**
Add any other context about the problem here.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/86314
