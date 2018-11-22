From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: set slurmd KillMode and add extraConfigPaths
Date: Thu, 22 Nov 2018 11:13:06 +0000
Message-ID: <50862.c440997378@nixpkgs.nixlore.dev>
In-Reply-To: <50862@nixpkgs.nixlore.dev>
References: <50862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50862#issuecomment-440997378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50862&attempt_id=59edd7dc-92ce-4371-9277-f7ca22ed0aff)

Attempted: nixosTests.slurm

Partial log (click to expand)
```
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/libexec/zfs/zpool.d/encdev: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
  CC      util/id.o
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/libexec/zfs/zpool.d/enc: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/sbin/fsck.zfs: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
  CC      net/wireless/wext-proc.o
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/share/initramfs-tools/scripts/local-top/zfs: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/share/initramfs-tools/hooks/zfs: interpreter directive changed from "/bin/sh" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/sh"
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/share/zfs/test-runner/bin/test-runner.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/27l1iai8hqchv3iv6k4k1fah4j424ik2-python-2.7.15/bin/python"
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/share/zfs/zfs-helpers.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/x8rywycnfhlq5ikr5rki37k4hwk2h2nj-zfs-user-0.7.12/share/zfs/smb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
```
