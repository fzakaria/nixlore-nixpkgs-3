From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: Make build on darwin possible
Date: Wed, 15 Nov 2017 17:14:53 +0000
Message-ID: <31707.r76861457@nixpkgs.nixlore.dev>
In-Reply-To: <31707@nixpkgs.nixlore.dev>
References: <31707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31707#pullrequestreview-76861457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
shrinking /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/lib/python3.6/site-packages/borg/compress.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/lib/python3.6/site-packages/borg/platform/posix.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/lib/python3.6/site-packages/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/share/man/
stripping (with flags -S) in /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/lib  /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/bin 
patching script interpreter paths in /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1
checking for references to /tmp/nix-build-borgbackup-1.1.1.drv-0 in /nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1...
wrapping `/nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/bin/borg'...
wrapping `/nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1/bin/borgfs'...
/nix/store/a7lmwvpfpca0979fw6b27nvjsz6p8118-borgbackup-1.1.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
