From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx-qt5 fails to build on stable
Date: Thu, 01 Aug 2019 09:48:09 +0000
Message-ID: <65716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65716
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx-qt5 fails to build on stable, similarly to bug #65547 . Solution by @worldofpeace will probably work. See the attached file ([fcitx-build.log](https://github.com/NixOS/nixpkgs/files/3456022/fcitx-build.log)) for a tail snippet of the build log.
Note that I have a following setting in configuration.nix:
`environment.extraOutputsToInstall = ["out"]; environment.pathsToLink = [ "/share/locale" ];`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65716
