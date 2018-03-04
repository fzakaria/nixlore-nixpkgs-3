From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-otp: 1.0.0 -> 1.1.0
Date: Sun, 04 Mar 2018 20:46:41 +0000
Message-ID: <36308.c370262527@nixpkgs.nixlore.dev>
In-Reply-To: <36308@nixpkgs.nixlore.dev>
References: <36308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36308#issuecomment-370262527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36308&attempt_id=398ce9d8-f9e5-491f-bc7b-5f1122449357)

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0
gzipping man pages under /nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0/lib
patching script interpreter paths in /nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0
/nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0...
/nix/store/52qiyppnwbs5jb26h4qghvmb9mqgxrfm-pass-otp-1.1.0
```
