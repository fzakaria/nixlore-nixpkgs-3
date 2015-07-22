From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs_git failing to build
Date: Wed, 22 Jul 2015 08:24:16 +0000
Message-ID: <8941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8941
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs_git has been failing to build since the update in 59faa759, based on the [log](https://hydra.nixos.org/build/23888132/nixlog/1) it appears the install procedure changed at some point and it's now trying to create files in /etc, but I don't know enough to figure out what needs to be changed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8941
