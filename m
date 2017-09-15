From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix 1.11.15 Not Installing on Ubuntu 16.04 LTS on Azure
Date: Fri, 15 Sep 2017 19:13:25 +0000
Message-ID: <29433.c329874581@nixpkgs.nixlore.dev>
In-Reply-To: <29433@nixpkgs.nixlore.dev>
References: <29433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29433#issuecomment-329874581
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages already exist on the machine:
```bash
$ sudo find / -name 'libz*'
/lib/x86_64-linux-gnu/libz.so.1
/lib/x86_64-linux-gnu/libz.so.1.2.8
/usr/src/linux-headers-4.4.0-28/zfs/lib/libzfs_core
/usr/src/linux-headers-4.4.0-28/zfs/lib/libzfs
/usr/src/linux-headers-4.4.0-28/zfs/lib/libzpool
/usr/lib32/libz.so.1
/usr/lib32/libz.so.1.2.8
...
```
