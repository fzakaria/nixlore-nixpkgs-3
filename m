From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mount option x-systemd.makefs fails due to hardcoded path
Date: Mon, 28 May 2018 15:36:05 +0000
Message-ID: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
/nix/store/gnz7xgrh04jarccmc2in0panz7c6lxya-systemd-237/lib/systemd/systemd-makefs

systemd-makefs[13822]: /sbin/mkfs.ext4 is not executable: No such file or directory
```
There is probably the same issue with x-systemd.growfs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41180
