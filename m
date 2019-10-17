From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blueman does not compile on master
Date: Thu, 17 Oct 2019 19:35:28 +0000
Message-ID: <71297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71297
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/48xgjz9dv9bw62sc80rnz934f49y44ly-1103.patch.drv'...

trying https://patch-diff.githubusercontent.com/raw/blueman-project/blueman/pull/1103.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2191    0  2191    0     0   6103      0 --:--:-- --:--:-- --:--:--  6086
hash mismatch in fixed-output derivation '/nix/store/b987m9pcff5nsqcpdln4lgab3p87bka7-1103.patch':
  wanted: sha256:0zqdi6ya97jljwinn10n9q6bixl23ww55c0pkhskn140qnrj42wf
  got:    sha256:1wibpwzglmdwl0dahszl5jk34gq1b5iiv79alys8vw82yplfkyvb
cannot build derivation '/nix/store/wmkb2hlkmy42vd72qqzibc1s2kk7xnx3-blueman-2.1.1.drv': 1 dependencies couldn't be built
```

Changing appropriate hash does not help as it tries to patch and failes due to patch not applicatable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71297
