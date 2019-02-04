From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce the primesieve package
Date: Mon, 04 Feb 2019 12:44:13 +0000
Message-ID: <55196.c460236506@nixpkgs.nixlore.dev>
In-Reply-To: <55196@nixpkgs.nixlore.dev>
References: <55196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55196#issuecomment-460236506
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti sorry for the missing patch, I'll push the fix with the `fetchpatch` command instead.

About `hackage-packages.nix`, my fix is temporary because it will be correctly (I assumed) overrode by the next update to `hackage-packages.nix`. Should I add a fix in `configuration-common.nix` which may become outdated really soon (next `hackage-packages.nix`) or should I add nothing and wait for the next `hackage-packages.nix` to fix itself?
