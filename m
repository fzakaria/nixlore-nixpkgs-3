From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.5 -> 3.6
Date: Sat, 10 Nov 2018 11:00:36 +0000
Message-ID: <50158.c437575819@nixpkgs.nixlore.dev>
In-Reply-To: <50158@nixpkgs.nixlore.dev>
References: <50158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50158#issuecomment-437575819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50158&attempt_id=ec9c9c88-7d53-44b8-b1b1-430cc5bd0279)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6
shrinking /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6/bin/android-file-transfer
shrinking /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6/bin/aft-mtp-mount
shrinking /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6/bin/aft-mtp-cli
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6/lib  /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6/bin
patching script interpreter paths in /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6
checking for references to /build in /nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6...
postPatchMkspecs
/nix/store/r8xwmm37v8dgbwfjvn29id8ij0sf9ssq-android-file-transfer-3.6
```
