From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Sun, 07 May 2017 19:26:00 +0000
Message-ID: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Staging recently introduced [a new hook](https://github.com/NixOS/nixpkgs/commit/94d164dd7f20c785a543d1fb1d5bd359fb38bd25) checking for $TMPDIR references. 

References occur in
- [5.6.2](http://hydra.nixos.org/build/52541212)
- [5.8.0](http://hydra.nixos.org/build/52532632), which is blocking Plasma

cc maintainer @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25585
