From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ixgbe: init at 6.4.5
Date: Sat, 26 Dec 2026 20:24:08 +0000
Message-ID: <583326.c8102462715@nixpkgs.nixlore.dev>
In-Reply-To: <583326@nixpkgs.nixlore.dev>
References: <583326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583326#issuecomment-8102462715
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentle ping @GaetanLepage @SuperSandro2000 — this PR is ready for review whenever you have a spare moment.

I've squashed it back to a single commit, cleaned up the stale draft wording, and CI checks (`Check`, `Lint`, `Eval`, `Build`) are green. It adds Intel's out-of-tree `ixgbe` 6.4.5 driver alongside `ixgbevf` without changing the default in-tree driver.

Also, I'm happy to be listed as maintainer for `linuxPackages.ixgbe` if that would help get it merged—just let me know and I'll add the entry back cleanly. Thanks!
