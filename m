From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autofs: do not strip needed symbols
Date: Wed, 01 Nov 2017 20:45:53 +0000
Message-ID: <31038.r73613029@nixpkgs.nixlore.dev>
In-Reply-To: <31038@nixpkgs.nixlore.dev>
References: <31038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31038#pullrequestreview-73613029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-linux

```
shrinking /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/lib/autofs/mount_ext2.so
shrinking /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/lib/autofs/lookup_nisplus.so
shrinking /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/lib/autofs/mount_nfs.so
shrinking /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/lib/autofs/mount_bind.so
gzipping man pages under /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/share/man/
stripping (with flags -S) in /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/lib  /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/sbin
patching script interpreter paths in /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3
checking for references to /tmp/nix-build-autofs-5.1.3.drv-0 in /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3...
moving /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/sbin/* to /nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3/bin
/nix/store/y19ha5f1i7sj6gsdhiq7lqn15pq40668-autofs-5.1.3
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
