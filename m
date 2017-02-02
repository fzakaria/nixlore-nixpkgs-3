From: "OJFord" <OJFord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keybase file system (KBFS) not working?
Date: Thu, 02 Feb 2017 15:16:26 +0000
Message-ID: <22375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22375
X-GitHub-Login: OJFord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can install Keybase package fine; at time of writing it's at the latest release 1.0.18.

However, after it's started and logged in etc. there's no file system available at `/keybase` as expected. Does this go somewhere else under NixOS, or is it just not working currently?

## Technical details

* System: (NixOS: `17.03pre99759.f66d782 (Gorilla)`)
* Nix version: `1.11.6`
* Nixpkgs version: `17.03pre99759.f66d782`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22375
