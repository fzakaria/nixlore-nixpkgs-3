From: "Gaulent" <Gaulent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ntfs3g: 2026.11.30 -> 2026.12.17
Date: Wed, 30 Dec 2026 23:24:56 +0000
Message-ID: <604497.c8237920779@nixpkgs.nixlore.dev>
In-Reply-To: <604497@nixpkgs.nixlore.dev>
References: <604497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604497#issuecomment-8237920779
X-GitHub-Login: Gaulent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affected by this on NixOS 26.11: Dolphin and plasmashell hang on an NTFS
partition mounted with ntfs-3g, stuck in fuse_getxattr while reading ACLs
(upstream tuxera/ntfs-3g#243). This also blocks suspend. Could this be reviewed/merged?
