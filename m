From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syslinux: missing mtools dependency
Date: Fri, 04 Dec 2015 22:28:15 +0000
Message-ID: <11472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11472
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It calls mcopy, which is in `mtools`:

```
syslinux /dev/sdc
sh: mcopy: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11472
