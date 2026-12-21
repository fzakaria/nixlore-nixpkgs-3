From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: enable structuredAttrs
Date: Mon, 21 Dec 2026 19:27:04 +0000
Message-ID: <594801.c7923893375@nixpkgs.nixlore.dev>
In-Reply-To: <594801@nixpkgs.nixlore.dev>
References: <594801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594801#issuecomment-7923893375
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 594801`
Commit: [`dab99c7e8fd9d61fb6088b382f427a22e399fa13`](https://github.com/NixOS/nixpkgs/commit/dab99c7e8fd9d61fb6088b382f427a22e399fa13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dab99c7e8fd9d61fb6088b382f427a22e399fa13..pull/594801/head))
Merge: [`c5817f7ee9e097b0d80cf785ca0b5289a16c9785`](https://github.com/NixOS/nixpkgs/commit/c5817f7ee9e097b0d80cf785ca0b5289a16c9785)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/50866791254/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- git-annex-remote-rclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- filen-desktop
- restique
- zerobyte
- deja-dup
- restic-browser

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- backrest
- git-annex-remote-rclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- deja-dup
- resticprofile
- restique
- filen-desktop
- zerobyte
- restic-browser

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 11 packages built:

- backrest
- filen-desktop
- git-annex-remote-rclone
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- restique
