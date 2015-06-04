From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS calls rm with wrong path
Date: Thu, 04 Jun 2015 11:03:46 +0000
Message-ID: <8171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8171
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seen while booting the NixOS installer:

```
machine# [    7.569436] systemd[513]: Failed at step EXEC spawning /nix/store/70cfx8gbw3hb6fix1x8gynn71dqinli5-zfs-user-0.6.4.1/bin/rm: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8171
