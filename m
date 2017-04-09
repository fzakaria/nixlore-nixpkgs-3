From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg-full: ffplay is missing
Date: Sun, 09 Apr 2017 20:55:41 +0000
Message-ID: <24783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24783
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ffplay seems to be missing in Nixpkgs. Installing packages `ffmpeg` and/or `ffmpeg-full` does not provide `ffplay` to the user.

### Steps to reproduce

1. Install `ffmpeg-full`
2. Observe that trying to run `ffplay` gives `ffplay: command not found`.

## Technical details

* System: NixOS: 17.03beta240.5c1fdb1 (Gorilla)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.03beta240.5c1fdb1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24783
