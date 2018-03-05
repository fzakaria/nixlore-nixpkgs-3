From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Mon, 05 Mar 2018 00:43:57 +0000
Message-ID: <36268.c370280373@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370280373
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nequi] ~/dev/upstream_nix master λ df -H                                                                                                                                                  1 ↵
Filesystem           Size  Used Avail Use% Mounted on
devtmpfs             414M     0  414M   0% /dev
tmpfs                4.2G   57M  4.1G   2% /dev/shm
tmpfs                2.1G  4.7M  2.1G   1% /run
tmpfs                4.2G  328k  4.2G   1% /run/wrappers
nixoszfs/root/nixos  236G  4.3G  232G   2% /
tmpfs                4.2G     0  4.2G   0% /sys/fs/cgroup
nixoszfs/home        234G  2.3G  232G   1% /home
/dev/sda1            315M   67M  248M  22% /boot
tmpfs                827M   13k  827M   1% /run/user/1000
```
