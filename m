From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eagle heavily outdated
Date: Tue, 17 Jul 2018 22:27:29 +0000
Message-ID: <43695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43695
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Eagle is version 7.7.0, while the latest is 9.1.0. I tried fixing it myself ([expression](https://hastebin.com/qikiwaqofe.nix)), but I got an OpenGL error I couldn't fix. It runs with `steam-run-native`; perhaps it's best to use an FHS env?


### Steps to reproduce
Install Eagle(, run it as freeware), watch it tell you that it's out of date.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43695
