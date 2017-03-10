From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: albert is not working: no result for queries
Date: Fri, 10 Mar 2017 14:35:46 +0000
Message-ID: <23710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23710
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Latest versions of [Albert](https://albertlauncher.github.io/) is not working as expected in NixOS. The latest one that works is version 0.8.11.

I have also opened an issue in albert's repository: https://github.com/albertlauncher/albert/issues/397

![albert](https://cloud.githubusercontent.com/assets/1217934/23799043/d76fed98-0585-11e7-8dc2-f885ff4f1e28.png)

### Steps to reproduce

Open albert (using a hotkey or from the system tray icon) and type a query in the input box. A list of applications should be shown so that the user could choose one to be executed. But no result is appearing.

[Albert's github page](https://github.com/albertlauncher/albert) has an animated image demonstrating how it would work.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
   `17.09pre102667.2839b10 (Hummingbird)`

* Nix version: (run `nix-env --version`)
   `nix-env (Nix) 1.11.7`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
   `"17.09pre102667.2839b10"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23710
