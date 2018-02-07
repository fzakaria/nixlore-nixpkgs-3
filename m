From: "bhairavah" <bhairavah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Wed, 07 Feb 2018 14:16:37 +0000
Message-ID: <5712.c363781872@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-363781872
X-GitHub-Login: bhairavah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

df -h
Filesystem      Size  Used Avail Use% Mounted on
udev            3.8G     0  3.8G   0% /dev
tmpfs           779M   78M  702M  10% /run
/dev/sda1       587G  205G  353G  37% /
tmpfs           3.9G  8.0K  3.9G   1% /dev/shm
tmpfs           5.0M  8.0K  5.0M   1% /run/lock
tmpfs           3.9G     0  3.9G   0% /sys/fs/cgroup
tmpfs           779M  4.0K  779M   1% /run/user/112
tmpfs           779M   68K  779M   1% /run/user/0


nope, that's not it. plenty of space available.
