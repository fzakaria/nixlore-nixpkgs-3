From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl start TAB-TAB" not working
Date: Wed, 21 Sep 2016 16:43:37 +0000
Message-ID: <18797.c248671083@nixpkgs.nixlore.dev>
In-Reply-To: <18797@nixpkgs.nixlore.dev>
References: <18797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18797#issuecomment-248671083
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed.
```
$ sudo systemctl start <TAB TAB>Unit tmp.mount could not be found.
Unit tmp.mount could not be found.

autovt@                        getty@                         proc-sys-fs-binfmt_misc.mount  sys-kernel-config.mount        systemd-rfkill@
container@                     mdadm-grow-continue@           serial-getty@                  systemd-backlight@             user@
container-getty@               mdmon@                         sys-fs-fuse-connections.mount  systemd-fsck@
```
