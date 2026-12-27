From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 3.30.0 -> 3.33.1
Date: Sun, 27 Dec 2026 15:26:58 +0000
Message-ID: <606965.r6522132610@nixpkgs.nixlore.dev>
In-Reply-To: <606965@nixpkgs.nixlore.dev>
References: <606965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606965#pullrequestreview-6522132610
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```bash
  nix-build -A vale https://github.com/pbsds/nixpkgs/archive/2708dbfecd231da13ce143789845df44864a4755.tar.gz
  ````
- The binary runs.
  ```bash
  ./result/bin/vale x.md
  ```
https://github.com/user-attachments/assets/70cf2a54-eebd-4e3f-bd85-087cf80ab3a4

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
