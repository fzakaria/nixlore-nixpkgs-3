From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc build references non-existing file
Date: Tue, 19 Apr 2016 16:17:05 +0000
Message-ID: <14827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14827
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i gcc-wrapper-5.3.0
```

returns

```
replacing old ‘gcc-wrapper-4.9.3’
installing ‘gcc-wrapper-5.3.0’
these derivations will be built:
  /nix/store/ghgvdwccpbqd3p384fhfvij0cd6mpx4k-gcc-5.3.0.drv
  /nix/store/bvrpsxvk1n33jzbsdaha3pdm296l5qqc-gcc-wrapper-5.3.0.drv
building path(s) ‘/nix/store/6cz4kpllk5r51jckq4fida4a4irk3l53-gcc-5.3.0’, ‘/nix/store/ciz4kxnl2ry3mrm3amvn6hh8ra2kyriq-gcc-5.3.0-man’, ‘/nix/store/dwq06w8y30jyyfpcs655353rwqwd69hm-gcc-5.3.0-lib’, ‘/nix/store/kxw1hqwbsadrhibc8bsqf2223xjbq46i-gcc-5.3.0-info’
$CPATH is `/nix/store/k0vlb3rd8v00gp2sr38lfzvfvqfjvbqd-zlib-1.2.8-dev/include'
$LIBRARY_PATH is `/nix/store/k0vlb3rd8v00gp2sr38lfzvfvqfjvbqd-zlib-1.2.8-dev/lib'
cat: /nix/store/82brnl5h9690b06s9sq5h2mx0m293lch-clang-wrapper-3.7.1/nix-support/libc-ldflags-before: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14827
