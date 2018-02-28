From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: 2018.02.08 -> 2018.02.22
Date: Wed, 28 Feb 2018 04:32:54 +0000
Message-ID: <36101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36101
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/.youtube-dl-wrapped -h` got 0 exit code
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/.youtube-dl-wrapped --help` got 0 exit code
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/.youtube-dl-wrapped --version` and found version 2018.02.22
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/youtube-dl -h` got 0 exit code
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/youtube-dl --help` got 0 exit code
- ran `/nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22/bin/youtube-dl --version` and found version 2018.02.22
- found 2018.02.22 with grep in /nix/store/a520a1ddi4fyfyjmkqpf5kgmdy481mpf-youtube-dl-2018.02.22

cc "@bluescreen303 @phreedom @AndersonTorres @fuuzetsu @fpletz"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36101
base-commit: 1e4ac41b570f27f6a557fc09e365be9d7e043441
