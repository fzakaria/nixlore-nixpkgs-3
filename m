From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp tmpfs is using the systemd upstream mount.
Date: Fri, 01 May 2026 01:26:50 +0000
Message-ID: <14777.c4357277072@nixpkgs.nixlore.dev>
In-Reply-To: <14777@nixpkgs.nixlore.dev>
References: <14777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14777#issuecomment-4357277072
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved: `boot.tmp.useTmpfs` now generates a NixOS-managed `tmp.mount` via `systemd.mounts` (see `nixos/modules/system/boot/tmp.nix`), with size/huge-pages exposed as options and full overrides available through `systemd.mounts`. Closing as stale.
