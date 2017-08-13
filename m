From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin is outdated, how to update it?
Date: Sun, 13 Aug 2017 04:05:47 +0000
Message-ID: <28225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28225
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am using firefox developer version 55.0b2 installed from `nixos.firefox-devedition-bin` with `-I nixpkgs=/path/to/this_repo_snapshot`.

The new version 56.0b is available. How can I update it?

Looking into `pkgs/applications/networking/browsers/firefox-bin/`, I found [update.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/update.nix) but I have no idea how to use it.

I know that someone will update it very soon but I want to learn from try doing it myself.

I can't find any documentation on this process.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28225
