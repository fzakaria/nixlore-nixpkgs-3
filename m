From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: move sshfs alias to aliases.nix and use sshfs-fuse
Date: Mon, 28 Dec 2026 10:33:40 +0000
Message-ID: <605965.c8147385393@nixpkgs.nixlore.dev>
In-Reply-To: <605965@nixpkgs.nixlore.dev>
References: <605965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605965#issuecomment-8147385393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks a few NixOS module when evaluated with `allowAliases = false`, which is a supported config flag. This should have migrated all `sshfs` references in NixOS too.

Handled in https://github.com/NixOS/nixpkgs/pull/608402
