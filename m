From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kwin segfaults on trunk
Date: Wed, 11 Apr 2018 09:46:52 +0000
Message-ID: <38752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38752
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
kwin segfaults at e4fd05449ede28da9672e4b96021fb2a7a949f3e (current trunk). 


### Steps to reproduce
Running 18.03's plasma5 session and issuing `kwin_x11 --replace` segfaults, or after nixos-rebuilding into recent trunk and starting plasma5 I get no window decorations because failing kwin. Tried the last plasma 5.12.2 commit (unfortunately I didn't note which one exactly because it took so long to build), but it segfaulted as well. 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38752
