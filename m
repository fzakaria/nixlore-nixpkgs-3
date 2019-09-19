From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_9: init
Date: Thu, 19 Sep 2019 22:45:48 +0000
Message-ID: <69115.c533336325@nixpkgs.nixlore.dev>
In-Reply-To: <69115@nixpkgs.nixlore.dev>
References: <69115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69115#issuecomment-533336325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't download a lot of the links

  Failure log
```
builder for '/nix/store/pm4naksvhdggbjn4l62qdnxcl8fv6sbb-cfe-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/cfe-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download cfe-9.0.0.src.tar.xz from any mirror
builder for '/nix/store/4mjdbcn3s1r9wqayvpd7ywhb75rzj47v-llvm-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/llvm-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download llvm-9.0.0.src.tar.xz from any mirror
builder for '/nix/store/xax1kbs5wxfpn4ngf1c3jy1kcjv8w80j-lld-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/lld-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download lld-9.0.0.src.tar.xz from any mirror
builder for '/nix/store/720jscfncmzlh0zpinsmf4rkpbp3i78c-clang-tools-extra-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/clang-tools-extra-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download clang-tools-extra-9.0.0.src.tar.xz from any mirror
builder for '/nix/store/mr6k78dw52p598j07zd5cq9nbr51bxhh-lldb-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/lldb-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download lldb-9.0.0.src.tar.xz from any mirror
builder for '/nix/store/whdz3xbxvkhs650lanbcib6vcmdd2g64-polly-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/polly-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download polly-9.0.0.src.tar.xz from any mirror
cannot build derivation '/nix/store/icl94z46bbn8cp8pqbviymfj558dza7j-llvm-9.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p120slawyzljrmidn9h0nw1ivh97sb38-llvm-9.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m3m5jpv752anqsmi5mma9layj777aq4z-clang-9.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pa0alk1w78ksfj4jibh4p72p2al112m3-clang-9.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/brd7kw88rgirlz52ggdip378dd1bz3bf-lld-9.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hfqr7xfxaw25x38hvs74jr9bj40z5bk-clang-tools-9.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wbapi6h8aykn08kldww7dmyp8gifpjg1-lldb-9.0.0.drv': 3 dependencies couldn't be built
builder for '/nix/store/g4cdcldknxqpk3jkb9c1iknwkp3wfjpr-compiler-rt-9.0.0.src.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://github.com/llvm/llvm-project/releases/download/llvmorg-9.0.0/compiler-rt-9.0.0.src.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download compiler-rt-9.0.0.src.tar.xz from any mirror
cannot build derivation '/nix/store/jy49m8m50z27jm5x96w5c1l2cvsh0qp7-compiler-rt-9.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5i6hd21ksk7xdywcqvrwrnasdijjlv38-clang-wrapper-9.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5j7gl9p5sgn07zivpz2liv00zkj3bp3q-clang-wrapper-9.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7lnfh5109lqxnfd9m43xqrwikjk7laah-env.drv': 7 dependencies couldn't be built
[0 built (7 failed), 0.0 MiB DL]
```
