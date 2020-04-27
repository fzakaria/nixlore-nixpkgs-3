From: "TinHead" <TinHead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 27 Apr 2020 16:33:52 +0000
Message-ID: <67465.c620096225@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-620096225
X-GitHub-Login: TinHead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Nothing special there.

`/dev/nvme0n1p7 on /mnt type ext4 (rw,relatime)`

Inodes seem to be fine:
```sudo df -ih /
Filesystem     Inodes IUsed IFree IUse% Mounted on
/dev/nvme0n1p5   3,2M  550K  2,7M   17% /
LixSurface% sudo df -ih /mnt
Filesystem     Inodes IUsed IFree IUse% Mounted on
/dev/nvme0n1p7    13M   53K   13M    1% /mnt
```
Let me know if you need more info.
