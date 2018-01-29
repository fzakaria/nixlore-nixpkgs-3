From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backport borgbackup 1.1.4 for release-17.09
Date: Mon, 29 Jan 2018 04:28:45 +0000
Message-ID: <34368.r92089864@nixpkgs.nixlore.dev>
In-Reply-To: <34368@nixpkgs.nixlore.dev>
References: <34368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34368#pullrequestreview-92089864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34368)

Partial log (click to expand)
```

Build finished. The manual pages are in _build/man.
make: Leaving directory '/private/tmp/nix-build-borgbackup-1.1.4.drv-0/borgbackup-1.1.4/docs'
post-installation fixup
gzipping man pages under /nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4/share/man/
stripping (with flags -S) in /nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4/lib  /nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4/bin
patching script interpreter paths in /nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4
wrapping `/nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4/bin/borg'...
wrapping `/nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4/bin/borgfs'...
/nix/store/s3j0yb4aa27zk8cgclc6b93mcsl2pbha-borgbackup-1.1.4
```
