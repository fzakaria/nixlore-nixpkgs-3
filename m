From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tilix segfaults when trying to change the window name by clicking on it
Date: Mon, 01 Jan 2018 19:55:02 +0000
Message-ID: <33288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33288
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Tilix allows changing its window title by simply clicking on the title itself in the titlebar. Then the title must be replaced by an input box.
Instead of that, Tilix segfaults.

### Steps to reproduce

Install Tilix. Launch Tilix. Click on Tilix titlebar.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03.git.0bbf671 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33288
