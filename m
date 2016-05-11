From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audit prevents gnome control center and online accounts from working
Date: Wed, 11 May 2016 07:19:43 +0000
Message-ID: <15380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15380
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log: [audit-dmesg.log.txt](https://github.com/NixOS/nixpkgs/files/258739/audit-dmesg.log.txt)
## Issue description

gnome online accounts no longer adds existing accounts (token is stored tho)
gnome control center lo longer starts
## Technical details

```
$ nixos-version
16.03.759.b10f61b (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15380
