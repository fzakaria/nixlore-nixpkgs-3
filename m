From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.4 -> 3.5
Date: Wed, 12 Sep 2018 12:03:50 +0000
Message-ID: <46570.c420623197@nixpkgs.nixlore.dev>
In-Reply-To: <46570@nixpkgs.nixlore.dev>
References: <46570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46570#issuecomment-420623197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46570&attempt_id=8fb7deb6-3a96-43e2-8ee6-2af74ee94a04)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5
shrinking /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5/bin/aft-mtp-cli
shrinking /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5/bin/aft-mtp-mount
shrinking /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5/bin/android-file-transfer
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5/lib  /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5/bin
patching script interpreter paths in /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5
checking for references to /build in /nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5...
postPatchMkspecs
/nix/store/rscq1imnzfmrhw02nhjq0sd1gqllpj9p-android-file-transfer-3.5
```
