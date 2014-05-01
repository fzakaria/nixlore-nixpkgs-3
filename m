From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-fstab-generator doesn't find fsck.ext3
Date: Thu, 01 May 2014 12:07:16 +0000
Message-ID: <2464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2464
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this error in my systemd journal:

```
systemd-fstab-generator[1016]: Checking was requested for /dev/disk/by-label/root, but /sbin/fsck.ext3 cannot be used: No such file or directory
```

Is this issue significant?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2464
