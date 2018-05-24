From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package name normalization
Date: Thu, 24 May 2018 03:29:11 +0000
Message-ID: <41007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41007
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I don't think there's an issue for this, so wanted to open this. Just some things to make package naming more consistent.

- [ ] All packages have a version
- [ ] Packages versions of dates unified (YYYY.MM.DD vs. YYYYMMDD vs. YYYY-MM-DD)
- [ ] Remove commit hash versions, replace with either "pre" style or dates
- [ ] Use "pre" suffix where appropriate over dates & commits
- [ ] Get rid of ```-git``` suffix wherever possible
- [ ] Remove other "flavor" suffixes wherever possible (```-sdl```, ```-gtk```, ```-qt```, ```-cli```) - needs community feedback

Some of these need community feedback on which is the "correct" way to do things. Unofficial releases are always hard to get right but I think we can settle on a standardized date scheming, hopefully in a way that preserves the ```nix-env -u``` behavior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41007
