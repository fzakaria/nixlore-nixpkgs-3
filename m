From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty icon corruption in KDE plasma (white triangle)
Date: Wed, 06 May 2020 18:41:03 +0000
Message-ID: <87128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87128
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
KDE has trouble with some SVGs, particularly the one bundled in alacritty.

**To Reproduce**
Steps to reproduce the behavior:
1. Install alacritty

**Expected behavior**
The icon was properly rendered.

**Screenshots**
 See picture of gwenview vs. inkscape vs icon in my taskbar.

![Screenshot_20200506_012705](https://user-images.githubusercontent.com/13316262/81215341-0d54a300-8f8e-11ea-8c24-c5b001c3672a.png)

**Additional context**
It seems alacritty bundles a png for KDE, as well as a high compat svg, I'm currently trying to make an overlay to fix this.

See: https://github.com/alacritty/alacritty/pull/2843

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87128
