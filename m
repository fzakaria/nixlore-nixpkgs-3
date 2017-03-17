From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser WebEngine backend has SSL errors on Google domains
Date: Fri, 17 Mar 2017 11:19:21 +0000
Message-ID: <23987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23987
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://github.com/qutebrowser/qutebrowser/issues/2319

Created this issue here because it seems to be specific to NixOS at this point, and we need a central place to track progress

### Steps to reproduce

Launch qutebrowser with `--backend webengine` and try to load a Google site.

## Technical details

* System:  17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23987
