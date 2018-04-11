From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build more commands from Apple's system_cmds
Date: Wed, 11 Apr 2018 02:28:22 +0000
Message-ID: <38715.c380306414@nixpkgs.nixlore.dev>
In-Reply-To: <38715@nixpkgs.nixlore.dev>
References: <38715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38715#issuecomment-380306414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38715&attempt_id=029aa518-4c3a-482f-98cd-4d6784de486f)

Attempted: openbsm, openpam

Partial log (click to expand)
```
shrinking /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/lib/auditfilter_noop.so.0.0.0
shrinking /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/sbin/auditfilterd
shrinking /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/sbin/auditreduce
shrinking /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/sbin/praudit
gzipping man pages under /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/lib  /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/sbin
patching script interpreter paths in /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1
checking for references to /build in /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1...
moving /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/sbin/* to /nix/store/ynsc3c60yzlg75p9j1jgi2i6qz3fqdfa-openbsm-1.1/bin
```
