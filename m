From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't create LVM snapthot
Date: Fri, 14 Aug 2015 08:16:17 +0000
Message-ID: <9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9246
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to create LVM snapshot of logical volume then found that I failed to do it:

```
[root@nixie:~]# lvcreate -L2G -s -n backup -p r /dev/nixos/root
  Can't process LV backup: snapshot target support missing from kernel?
  Failed to suspend origin root
```

Of course, I use 32-bit PAE linux kernel without any my own modifications.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9246
