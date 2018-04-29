From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ldb:_1.1.27_=E2=86=92_1.1.31?=
Date: Sun, 29 Apr 2018 11:07:37 +0000
Message-ID: <39669.c385243309@nixpkgs.nixlore.dev>
In-Reply-To: <39669@nixpkgs.nixlore.dev>
References: <39669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39669#issuecomment-385243309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39669&attempt_id=cd397a88-d3c2-4b06-80ee-41e83235f072)

Attempted: sssd, autofs5

Partial log (click to expand)
```
shrinking /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/lib/autofs/lookup_file.so
shrinking /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/lib/autofs/lookup_multi.so
shrinking /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/lib/autofs/mount_changer.so
shrinking /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/lib/autofs/lookup_sss.so
gzipping man pages under /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/share/man/
patching script interpreter paths in /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4
checking for references to /build in /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4...
moving /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/sbin/* to /nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4/bin
/nix/store/rqdxvhp35h605qb7lir34hlbpis6g4ji-sssd-1.16.1
/nix/store/5z45w9hxqlkl4260qw0n7ask9kxjiak7-autofs-5.1.4
```
