From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: fix ssh binary location
Date: Sun, 29 Oct 2017 06:58:36 +0000
Message-ID: <30897.r72689034@nixpkgs.nixlore.dev>
In-Reply-To: <30897@nixpkgs.nixlore.dev>
References: <30897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30897#pullrequestreview-72689034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
shrinking /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/lib/python3.6/site-packages/borg/item.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/lib/python3.6/site-packages/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/lib/python3.6/site-packages/borg/platform/posix.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/share/man/
stripping (with flags -S) in /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/lib  /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/bin
patching script interpreter paths in /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1
checking for references to /tmp/nix-build-borgbackup-1.1.1.drv-0 in /nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1...
wrapping `/nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/bin/borgfs'...
wrapping `/nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1/bin/borg'...
/nix/store/qcl2i97zhp3ip54yjb1y0cv71fgas4iz-borgbackup-1.1.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
