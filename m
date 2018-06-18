From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Mon, 18 Jun 2018 08:58:42 +0000
Message-ID: <30192.c397987550@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-397987550
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, not just python2, but nfs-utils, too

Regarding this: "Should we also have this package in the official binary cache, so that people who want to use Grub and ZFS do not have to build it during installation?"

How to include in the official cache two versions of Grub2? Otherwise, tests would fail.
