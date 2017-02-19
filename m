From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Hack as KDE dependency
Date: Sun, 19 Feb 2017 00:14:08 +0000
Message-ID: <22975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22975
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Hack font is the recommended monospaced font for KDE since plasma 5.8.
Currently, Hack isn't installed with KDE and the first available font is used by KDE (arimo in my case).

### Steps to reproduce

Install KDE on a fresh NixOS installation. Noto is installed but not **Hack**.

## Technical details

* System: NixOS: `unstable-channel`
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre101267.a9584c9"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22975
