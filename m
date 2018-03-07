From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 2017-12-14 -> 0.1
Date: Wed, 07 Mar 2018 18:46:04 +0000
Message-ID: <36440.c371241842@nixpkgs.nixlore.dev>
In-Reply-To: <36440@nixpkgs.nixlore.dev>
References: <36440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36440#issuecomment-371241842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36440&attempt_id=e9c525d9-1531-4b6d-8f62-d4c588cdeb04)

Partial log (click to expand)
```
wrapping `/nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1
shrinking /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/libexec/iwd
shrinking /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/bin/iwmon
shrinking /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/bin/iwctl
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/libexec  /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1/bin
patching script interpreter paths in /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1
checking for references to /build in /nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1...
/nix/store/4a0lbhrqx3yqsxm6mr2fsjbx3mcyl57m-iwd-0.1
```
