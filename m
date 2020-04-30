From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New Terminator package using Python 3
Date: Thu, 30 Apr 2020 18:12:16 +0000
Message-ID: <86415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86415
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`terminator` is already packaged in nixpkgs, but the upstream project has been taken over by new maintainers who have ported it to Python 3 and are continuing development. As far as I know this new version is also used by Debian/Ubuntu (it has python3 dependencies in those distros).

I have a local attempt at a new derivation and it Works For Me™, but it has a patch in it which I don't think it should need. Also, maybe the original maintainer @bjornfor may want to do the update? If desired I can open a PR with my current state of affairs.

**Metadata**

* homepage URL: https://github.com/gnome-terminator/terminator
* license: GPL2
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86415
