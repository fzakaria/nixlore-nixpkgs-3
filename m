From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add patch to fix btrfs deadlocks to affected kernels
Date: Wed, 08 Apr 2015 17:59:47 +0000
Message-ID: <7273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7273
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a temporary patch which should fix a very nasty issue [1] for btrfs users. I personally was bitten by it a few times; it needs `btrfs check` from either a LiveUSB or a debug shell in initrd to boot system again. cc @shlevy @thoughtpolice 

[1]: https://btrfs.wiki.kernel.org/index.php/Gotchas , p. 1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7273
base-commit: fa8940dd601947b65c5edfbe208a4cc572a8cf94
