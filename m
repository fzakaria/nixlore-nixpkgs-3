From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pstree can't download its source files (404)
Date: Sun, 14 Feb 2016 06:38:41 +0000
Message-ID: <12989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12989
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following output from `nix-env -i pstree`:

```
installing ‘pstree-2.39’
these derivations will be built:
  /nix/store/ylh2kqk694j5fi08x1axbdbv52q22r3l-pstree-2.39.tar.gz.drv
  /nix/store/s65jj5ykgaac9rq67yh6szlr7s1wr1wh-pstree-2.39.drv
building path(s) ‘/nix/store/s8djv0wrbhp0rvr1725d9sz6ihzy078s-pstree-2.39.tar.gz’

trying http://www.sfr-fresh.com/unix/misc/pstree-2.39.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download pstree-2.39.tar.gz from any mirror
builder for ‘/nix/store/ylh2kqk694j5fi08x1axbdbv52q22r3l-pstree-2.39.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/s65jj5ykgaac9rq67yh6szlr7s1wr1wh-pstree-2.39.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/s65jj5ykgaac9rq67yh6szlr7s1wr1wh-pstree-2.39.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12989
