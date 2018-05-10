From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig, misc A/V packages: No crossAttrs
Date: Thu, 10 May 2018 06:18:54 +0000
Message-ID: <40275.c387963291@nixpkgs.nixlore.dev>
In-Reply-To: <40275@nixpkgs.nixlore.dev>
References: <40275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40275#issuecomment-387963291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40275&attempt_id=f66c18b8-951d-4896-a695-515edfa90b38)

Attempted: fontconfig

Partial log (click to expand)
```
shrinking /nix/store/naaclcxzgdcbbwb0vs8csccaxqf3zpz3-fontconfig-2.12.6-lib/lib/libfontconfig.so.1.10.1
strip is /nix/store/q2aqbrb18bhmisv5kcgbddikf63ywhqg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naaclcxzgdcbbwb0vs8csccaxqf3zpz3-fontconfig-2.12.6-lib/lib
patching script interpreter paths in /nix/store/naaclcxzgdcbbwb0vs8csccaxqf3zpz3-fontconfig-2.12.6-lib
checking for references to /build in /nix/store/naaclcxzgdcbbwb0vs8csccaxqf3zpz3-fontconfig-2.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/j3raqrcdk0vicz49zqkx32nlycc7mvm7-fontconfig-2.12.6
strip is /nix/store/q2aqbrb18bhmisv5kcgbddikf63ywhqg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/j3raqrcdk0vicz49zqkx32nlycc7mvm7-fontconfig-2.12.6
checking for references to /build in /nix/store/j3raqrcdk0vicz49zqkx32nlycc7mvm7-fontconfig-2.12.6...
/nix/store/7nidfamlwbm655i9q0nvxrxwrlyg114w-fontconfig-2.12.6-bin
```
