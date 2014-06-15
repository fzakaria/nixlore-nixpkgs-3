From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot restore sessions with Firefox 30.0
Date: Sun, 15 Jun 2014 12:08:14 +0000
Message-ID: <2950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2950
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

Sessions are not restored on startup of Firefox 30.0.
### Steps to reproduce
1. `nix-env -i firefox`.
2. Start firefox.
3. Open the Preference.
4. In `General` tab, select `Show my windows and tabs from last time` for `When Nightly starts`.
5. Open `about:mozilla` and `about:blank`.
6. Hit Ctrl-Q to quit the Firefox.
7. Start firefox again.
### Expected

Firefox opens `about:mozilla` and `about:blank`
### Actual

Opens the start page.
### Note

It works for Firefox 30.0 for Mac, 30.0 for Windows, or 29.0.1 for NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2950
