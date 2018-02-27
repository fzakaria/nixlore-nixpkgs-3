From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 05:02:47 +0000
Message-ID: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode -h` got 0 exit code
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode --help` got 0 exit code
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode -V` and found version 4.0.0
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode --version` and found version 4.0.0
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode -h` and found version 4.0.0
- ran `/nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0/bin/qrencode --help` and found version 4.0.0
- found 4.0.0 with grep in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0
- found 4.0.0 in filename of file in /nix/store/vfpi2hpblg4hrydn0ip56nq00n3px1sq-libqrencode-4.0.0

cc "@adolfogc"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35800
base-commit: 02fd566db5874a71c29e08ea75603edbcd9c83c3
