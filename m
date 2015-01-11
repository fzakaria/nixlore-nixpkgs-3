From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox test is failing
Date: Sun, 11 Jan 2015 14:06:16 +0000
Message-ID: <5708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5708
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @aszlig Me and another person using latest unstable release at commit 173f41c, when building with `virtualboxHost.enable = true` get this out path: `/nix/store/mjbidb54wmmga9wym3mvvn05rchvppdr-virtualbox-4.3.20-3.14.27`

But on hydra the build is http://hydra.nixos.org/build/18579210 and the path `/nix/store/glzyvwqarn9h6596daj1qm1nxiaykhc5-virtualbox-4.3.20-3.14.27`

Now investigating what's the possible difference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5708
