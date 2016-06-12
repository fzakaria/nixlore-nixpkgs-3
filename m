From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Additional binary caches for unusual flags
Date: Sun, 12 Jun 2016 19:40:44 +0000
Message-ID: <16190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16190
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There a lot of widely used variants for lots of packages, like support of `gtk`, `qt`, `jack`, `pulseaudio`, or even if I choose unusual option for package like `ffmpeg`, a lot of packages build from sources then.

This's feature request.

---

So I propose to auto-generate custom names for packages with various variants like `emacs-with-gtk3-depend-on-ffmpeg-with-lame`, put them to `all-packages.nix` to force `hydra` build binary versions for them. And make additional binary caches for such stuff similar to Arch Linux's AUR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16190
