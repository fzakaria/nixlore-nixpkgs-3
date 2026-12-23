From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papeer: 0.9.1 -> 0.9.2
Date: Wed, 23 Dec 2026 10:59:46 +0000
Message-ID: <605676.r6477932542@nixpkgs.nixlore.dev>
In-Reply-To: <605676@nixpkgs.nixlore.dev>
References: <605676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605676#pullrequestreview-6477932542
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
  nix-build -A papeer https://github.com/r-ryantm/nixpkgs/archive/e2d5b10e58ff829ef22e582c5f48b367f0d74261.tar.gz
  ````
- The binary runs.
  ```bash
  ./result/bin/papeer get 'https://lwn.net/Articles/1115788' --selector='.maincolumn'
  ```
https://github.com/user-attachments/assets/20ab3b95-6614-4277-aa7a-799c0c7236f8

https://github.com/user-attachments/assets/634f8477-4834-4b7e-bc86-f6f0ed25caa6

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
