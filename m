From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prosody: 0.9.12 -> 0.10.0
Date: Wed, 28 Feb 2018 03:10:47 +0000
Message-ID: <35976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35976
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/prosody -h` got 0 exit code
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/prosody --help` got 0 exit code
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/prosody help` got 0 exit code
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosody-wrapped -h` got 0 exit code
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosody-wrapped --help` got 0 exit code
- ran `/nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0/bin/.prosody-wrapped help` got 0 exit code
- found 0.10.0 with grep in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0
- found 0.10.0 in filename of file in /nix/store/l1z88ka2184d62bd6giypnq2gqvg1gc0-prosody-0.10.0

cc ""

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35976
base-commit: a9a786943af1ef4c3451985a9364409b0cf77c74
