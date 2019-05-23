From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.rpmfluff: 0.5.6 -> 0.5.7.1
Date: Thu, 23 May 2019 11:52:14 +0000
Message-ID: <61917.r241152020@nixpkgs.nixlore.dev>
In-Reply-To: <61917@nixpkgs.nixlore.dev>
References: <61917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61917#pullrequestreview-241152020
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 61917` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- fedpkg

  3 package were build:
- python27Packages.rpkg
  - python27Packages.rpmfluff
  - python37Packages.rpmfluff

---
But `fedpkg` check phase is already failing on Hydra

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
