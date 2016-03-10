From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add kde5.kdenlive again
Date: Thu, 10 Mar 2016 19:38:13 +0000
Message-ID: <13820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13820
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was present in NixOS 15.09 in Version 15.04, now it's gone completely

added in  https://github.com/NixOS/nixpkgs/commit/5b640cd1a58e336073258162ada9f793519c2e4e#diff-38d7d08a4bd041e60696a477481afa3d

@ttuegel @viric
### Expected result

be able to install Kdenlive 15.12
source is already there: https://github.com/NixOS/nixpkgs/blob/6a4c8b0a12e9a2508f049434a9b302c108a62a40/pkgs/desktops/kde-5/applications-15.12/srcs.nix#L925
### Actual result

```
$ nix-env -iA nixos.kde5.kdenlive
error: attribute ‘kdenlive’ in selection path ‘nixos.kde5.kdenlive’ not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13820
