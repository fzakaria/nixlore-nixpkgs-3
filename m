From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split up pkgs/development/libraries
Date: Thu, 19 Apr 2018 19:01:29 +0000
Message-ID: <39169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39169
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```pkgs/development/libraries``` has 1225 entries right now. It would be nice to split them up a little bit. At the least I want to get it below 1000 which is GitHub's max directory size.

- [ ] Move all SDL stuff to pkgs/development/libraries/SDL (~10)
- [ ] Move all QT stuff to pkgs/development/libraries/qt (~5)
- [ ] Move all GTK stuff to pkgs/development/libraries/gtk (~5)
- [ ] Move video stuff to pkgs/development/libraries/videos (~50)
- [ ] Add pkgs/development/libraries/data for libraries related to XML, JSON, (~50)
- [ ] Add pkgs/development/libraries/networking for libraries related to internet, networking, etc. (~50)
- [ ] Cleanup miscellaneous things that can be combined (taglib, vapoursynth, polkit, libnetfilter, gupnp, at-spi2, mesa, pcre, libdbusmenu, etc.) (~10)

Any objections to this? Pull requests towards this would be appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39169
