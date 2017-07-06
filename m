From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mount.nfs returns unexpected output
Date: Thu, 06 Jul 2017 16:34:05 +0000
Message-ID: <27182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27182
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
mount.nfs -v nixoshost:/a /mnt/a
mount.nfs: timeout set for Thu Jul  6 18:31:07 2017
mount.nfs: trying text-based options 'vers=4.2,addr=192.168.1.8,clientaddr=192.168.1.77'
mount.nfs: mount(2): No such file or directory
```

`17.03.1458.057f89b934 (Gorilla)`

The unexpected output is:
```
mount.nfs: mount(2): No such file or directory
```

@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27182
