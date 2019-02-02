From: "jackTaw88" <jackTaw88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "git-gui" is not inside gitAndTools.gitFull package
Date: Sat, 02 Feb 2019 07:34:44 +0000
Message-ID: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071
X-GitHub-Login: jackTaw88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I installed gitandtools.gitfull package:

https://nixos.org/nixos/packages.html#gitandtools.gitfull

It does not include "git-gui" which is coming with all other download packages from: https://git-scm.com/download/linux

source:
https://git.wiki.kernel.org/index.php/InterfacesFrontendsAndTools#git-gui_.28distributed_with_Git.29

> Stable versions are shipped with Core Git since version 1.5. 

1- Why it is not included?
2- Is there any another nix package where I can find it?

Thanks in advance

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55071
