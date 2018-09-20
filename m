From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.61 -> 1.2.70
Date: Thu, 20 Sep 2018 19:22:40 +0000
Message-ID: <47038.c423302414@nixpkgs.nixlore.dev>
In-Reply-To: <47038@nixpkgs.nixlore.dev>
References: <47038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47038#issuecomment-423302414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47038&attempt_id=f0c93740-79d2-4488-b5f0-468d92a3cd84)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/lib  /nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin
patching script interpreter paths in /nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/0jwxqrw7z2sbmja4hqg7997igbasn71q-kotlin-1.2.70
```
