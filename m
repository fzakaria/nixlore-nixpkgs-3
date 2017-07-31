From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome doesn't to build (curls fail)
Date: Mon, 31 Jul 2017 19:36:51 +0000
Message-ID: <27811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27811
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

google-chrome is refusing to build, seemingly because curl fails on all the mirrors. 

Since the chrome derivation gets its version numbers from the chromium derivation, it could be that chrome's numbering has started to deviate. Otherwise all the mirrors are outdated, which seems unlikely; in any case I haven't managed to find any official archive of old chrome .debs - it seems in fact google is actively suppressing them.

### Steps to reproduce

Try and build google-chrome

## Technical details

* System: NixOS 17.03
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1623.138313fe01
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27811
