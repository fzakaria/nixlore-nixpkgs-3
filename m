From: "segfault3" <segfault3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop launchers not accessible via GNOME until new login
Date: Sun, 03 May 2020 13:18:38 +0000
Message-ID: <86647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86647
X-GitHub-Login: segfault3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing an application, I can't access its desktop launcher via GNOME (for example by searching for it via GNOME Shell's search) until I log out of GNOME and log in again.

**To Reproduce**
Steps to reproduce the behavior:
1. Install a new application. For example, I installed Thunderbird by adding it to `environment.systemPackages` in `/etc/nixos/configuration.nix` and running `sudo nixos-rebuild switch`.
2. Try to start Thunderbird via GNOME Shell by opening the GNOME Shell activities overview and typing "Thunderbird" into the search entry. Thunderbird is not found.
3. Log out of GNOME and back in again.
4. Repeat step 2, this time Thunderbird is found.

**Expected behavior**
Thunderbird should be found via the GNOME Shell search without having to log out and back in again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86647
