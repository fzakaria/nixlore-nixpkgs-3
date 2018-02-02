From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Fri, 02 Feb 2018 09:47:27 +0000
Message-ID: <34508.c362537858@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-362537858
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
df
\Filesystem     1K-blocks    Used Available Use% Mounted on
devtmpfs          299840       0    299840   0% /dev
tmpfs            2998400       0   2998400   0% /dev/shm
tmpfs            1499200    6660   1492540   1% /run
tmpfs            2998396  195368   2803028   7% /
/dev/root        3922944 1492096   2430848  39% /iso
/dev/loop0        891264  891264         0 100% /nix/.ro-store
tmpfs            2998396  103816   2894580   4% /nix/.rw-store
unionfs          3889660  995080   2894580  26% /nix/store
tmpfs            2998396       0   2998396   0% /sys/fs/cgroup
tmpfs             599676       4    599672   1% /run/user/0
/dev/sda2       25671996 4545880  19799012  19% /mnt
/dev/sda1         523248     176    523072   1% /mnt/boot
```
