From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome_mplayer fails with format string build warning
Date: Mon, 20 Mar 2017 00:20:49 +0000
Message-ID: <24096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24096
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gnome_mplayer fails to build with a warning about a pretty bad-looking format string vulnerability:
[gnome-mplayer-fail.txt](https://github.com/NixOS/nixpkgs/files/853707/gnome-mplayer-fail.txt)


### Steps to reproduce
Install gnome_mplayer.


## Technical details

* System: (NixOS: 16.09.1836.067e66a (Flounder))
* Nix version: 16.09.1836.067e66a (Flounder)
* Nixpkgs version: "16.09.1836.067e66a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24096
