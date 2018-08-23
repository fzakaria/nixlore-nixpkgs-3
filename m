From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: 2.0.3 -> 2.0.4
Date: Thu, 23 Aug 2018 18:04:17 +0000
Message-ID: <45385.c415513889@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385#issuecomment-415513889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45385&attempt_id=e234f7f2-ba71-4edd-8fb2-79e616133ec7)

Attempted: tests.installer.luksroot

Partial log (click to expand)
```
machine: exit status 0
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > building the configuration in /mnt/etc/nixos/configuration.nix...
machine# GC Warning: Bad initial heap size 100000 - ignoring it.
[  909.206901] systemd[1]: Starting Cleanup of Temporary Directories...
machine# [  910.921747] systemd[1]: Started Cleanup of Temporary Directories.
[  982.673683] NOHZ: local_softirq_pending 08
[ 1160.180650] hrtimer: interrupt took 5130261 ns
building of '/nix/store/mpp7p1wf1kcwcw8fc0dapsr0lvz6n4cw-vm-test-run-installer-luksroot.drv' timed out after 1800 seconds
error: build of '/nix/store/mpp7p1wf1kcwcw8fc0dapsr0lvz6n4cw-vm-test-run-installer-luksroot.drv' failed
```
