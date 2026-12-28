From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: move sshfs alias to aliases.nix and use sshfs-fuse
Date: Mon, 28 Dec 2026 01:29:56 +0000
Message-ID: <605965.c8135575262@nixpkgs.nixlore.dev>
In-Reply-To: <605965@nixpkgs.nixlore.dev>
References: <605965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605965#issuecomment-8135575262
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a few NixOS module when evaluated with `allowAliases = false`, which is a supported config flag. This should have migrated all `sshfs` references in NixOS too.
