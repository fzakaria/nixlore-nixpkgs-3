From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add github atom, a hackable text editor for the 21st Century
Date: Sat, 07 Jun 2014 11:00:58 +0000
Message-ID: <2858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2858
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds are based on unofficial webupd8 builds, because:

Github does not provide official linux builds and it's really hard to build atom from source deterministically, because of it's custom atom package manager and installation scripts(just don't try to write apm2nix, it's nonsense, different hack can be used). I tried really hard, trying to hack their atom package manager, and i failed.  I don't say it is impossible, i just say, that currently it's not worth it. Before it's even sane to package atom from source, we should build `libchromiumcontent` from source(@aszlig do you think is possible ?), and i might try to build atom deterministically from source then.

PS: One of the main atom developers said that they will provide official linux builds, so i might just fix this expression latter to use them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2858
base-commit: 36e6eda5fc21e655b172a3c8a445930bafb64e73
