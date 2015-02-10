From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boost 1_57 download url returns 403
Date: Tue, 10 Feb 2015 16:19:28 +0000
Message-ID: <6286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6286
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this when trying to install lldb using the git master branch

```
installing ‘lldb-3.4’
these derivations will be built:
  /nix/store/ksphhl91zvk6zaj9wpmh8k0cliir2jkz-lldb-3.4.src.tar.gz.drv
  /nix/store/9bibxnc8hgkzykkfkf0x0d8gf6ksvq4y-cfe-3.4.2.src.tar.gz.drv
  /nix/store/n2543r0hlibg7yl4qd9yl0v6fskhkayr-clang-tools-extra-3.4.src.tar.gz.drv
  /nix/store/nnq165g67crkpfvpnzl79iqxxpwpry8x-clang-3.4.2.drv
  /nix/store/w5f8c9ig4pj53dh6msvkigm2l1hd48zz-icu4c-53_1-src.tgz.drv
  /nix/store/9w63sn4iz03m49y8m19lx4w2frx03lsx-icu4c-53.1.drv
  /nix/store/sh6gw1g4w60f9qyhih72wvj0rd3xppls-boost_1_57_0.tar.bz2.drv
  /nix/store/kncb634yp55h5bcfqf11mfn7fv4ij690-boost-1.57.0.drv
  /nix/store/s5cnygdcxkq48p6nz9hsdcwfs4r8pbq1-swig-1.3.40.tar.gz.drv
  /nix/store/9irlmwb4qvifglsdrvqw90ivmyx3pdzp-tcl8.5.15-src.tar.gz.drv
  /nix/store/ya8dcjrf2q101s1dij8m7m1b6n7zj3zr-tcl-8.5.15.drv
  /nix/store/ziny7sw6z21c65ik7wkfxqjpaq7l8vk5-swig-1.3.40.drv
  /nix/store/03frvx5s6vqykabdakddk32k9i9j3wkp-lldb-3.4.drv
building path(s) ‘/nix/store/npxg32q4xnniddfq1rasqsxn5f6ln4nq-lldb-3.4.src.tar.gz’

trying http://tarballs.nixos.org/sha256/0h8cmjrhjhigk7k2qll1pcf6jfgmbdzkzfz2i048pkfg851s0x4g
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 11.5M  100 11.5M    0     0  6040k      0  0:00:01  0:00:01 --:--:-- 6054k
building path(s) ‘/nix/store/zj0v9znk2dxnjhifagd1qz2472wsy82k-boost_1_57_0.tar.bz2’

trying http://prdownloads.sourceforge.net/boost/boost_1_57_0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 403 Forbidden

trying http://heanet.dl.sourceforge.net/sourceforge/boost/boost_1_57_0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   389    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   635  100   635    0     0    806      0 --:--:-- --:--:-- --:--:--   806
output path ‘/nix/store/zj0v9znk2dxnjhifagd1qz2472wsy82k-boost_1_57_0.tar.bz2’ should have sha256 hash ‘0rs94vdmg34bwwj23fllva6mhrml2i7mvmlb11zyrk1k5818q34i’, instead has ‘0b0l0lbmv7svj36b7j0l3yi74s8qg85bf04a95jivji3f51z96jc’
cannot build derivation ‘/nix/store/kncb634yp55h5bcfqf11mfn7fv4ij690-boost-1.57.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/b9lhihi1rpvq3kxc2lfzvvsmcifi3m5a-cfe-3.4.2.src.tar.gz’
cannot build derivation ‘/nix/store/ziny7sw6z21c65ik7wkfxqjpaq7l8vk5-swig-1.3.40.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/03frvx5s6vqykabdakddk32k9i9j3wkp-lldb-3.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/03frvx5s6vqykabdakddk32k9i9j3wkp-lldb-3.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6286
