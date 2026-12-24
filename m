From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Thu, 24 Dec 2026 09:25:08 +0000
Message-ID: <562683.c8028085753@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-8028085753
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224092508.1nf551Q9kLEKzaxHHFypI0lGaS_yqb63F_uigKXqQW0@z>

Looks like at least `nixd` and `bloaty` are failing to build in `master` now:
- `nixd` upstream: https://github.com/nix-community/nixd/issues/948
- `nixd` in `nixpkgs`: https://github.com/NixOS/nixpkgs/pull/606829
- `bloary` in `nixpkgs`: https://github.com/NixOS/nixpkgs/pull/606889
