From: "dontdieych" <dontdieych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to boot from usb stick made by unetbootin
Date: Sun, 30 Nov 2014 10:53:50 +0000
Message-ID: <5187.c64981868@nixpkgs.nixlore.dev>
In-Reply-To: <5187@nixpkgs.nixlore.dev>
References: <5187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5187#issuecomment-64981868
X-GitHub-Login: dontdieych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% mkdiskimage -4 /dev/sdb 0 64 32
% sudo fdisk -l /dev/sdb

Disk /dev/sdb: 980 MiB, 1027604480 bytes, 2007040 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0xa867b817

Device     Boot Start     End Sectors  Size Id Type
/dev/sdb4  *       32 2007039 2007008  980M  6 FAT16

%
```
