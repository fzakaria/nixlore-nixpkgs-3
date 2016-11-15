From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE 5 packages missing from binary cache
Date: Tue, 15 Nov 2016 20:36:39 +0000
Message-ID: <20445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20445
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gwenview, kdenlive and possibly others are missing from the release-16.09 jobset, see e.g. http://hydra.nixos.org/eval/1304471?filter=gwenview&compare=1304397. Thus they get built from source which is annoying.

### Steps to reproduce
```
$ nix-build '<nixpkgs>' -A kde5.gwenview
```
## Technical details

* System: 16.09.1026.5ddaca1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20445
