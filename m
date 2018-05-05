From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: enable python command
Date: Sat, 05 May 2018 21:14:38 +0000
Message-ID: <39919.c386835504@nixpkgs.nixlore.dev>
In-Reply-To: <39919@nixpkgs.nixlore.dev>
References: <39919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39919#issuecomment-386835504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39919&attempt_id=3b88a6f3-d70d-4bad-bd2d-d77ea505a59f)

Attempted: ledger

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1
shrinking /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/lib/libledger.so.3
shrinking /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/lib/python2.7/site-packages/ledger.so
shrinking /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/bin/ledger
gzipping man pages under /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/lib  /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1/bin
patching script interpreter paths in /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1
checking for references to /build in /nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1...
/nix/store/bhiymwilri6a3jpgmyifw13fhm6ah0p7-ledger-3.1.1
```
